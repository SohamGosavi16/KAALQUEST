import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Idempotent seeder generating verified, site-specific quiz, riddle, and
/// expedition challenges for imported global UNESCO World Heritage sites.
///
/// Uses only verified metadata from `HeritageSite` and `assets/data/unesco_whc001.json`
/// (UNESCO World Heritage Centre, CC BY-SA 4.0). Never invents historical facts
/// and preserves all existing Indian/Maharashtra challenges and player progress.
class UnescoQuizSeeder {
  const UnescoQuizSeeder._();

  static const String _unescoSourceAttribution =
      'UNESCO World Heritage Centre (data.unesco.org/whc001) • CC BY-SA 4.0';

  static const Map<String, String> _criteriaMeanings = {
    '(i)': 'A masterpiece of human creative genius',
    '(ii)':
        'Important interchange of human values on architecture or town-planning',
    '(iii)':
        'Unique or exceptional testimony to a cultural tradition or civilization',
    '(iv)':
        'Outstanding example of a building, architectural ensemble, or landscape',
    '(v)': 'Outstanding example of a traditional human settlement or land-use',
    '(vi)':
        'Directly associated with events, living traditions, ideas, or beliefs',
    '(vii)':
        'Superlative natural phenomena or areas of exceptional natural beauty',
    '(viii)':
        'Outstanding example representing major stages of Earth\'s history',
    '(ix)':
        'Outstanding example of ongoing ecological and biological processes',
    '(x)':
        'Most important natural habitats for in-situ conservation of biodiversity',
  };

  /// Seeds at least 3 verified individual/shared challenges plus expedition-only
  /// challenges for every active main UNESCO site that has fewer than 3 challenges.
  static Future<int> seedGlobalUnescoChallenges(
    Session session, {
    String jsonPath = 'assets/data/unesco_whc001.json',
  }) async {
    final mainSites = await HeritageSite.db.find(
      session,
      where: (t) =>
          t.isActive.equals(true) &
          t.isComponent.equals(false) &
          t.unescoId.notEquals(null),
      orderBy: (t) => t.id,
    );
    if (mainSites.isEmpty) return 0;

    final existingChallenges = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );

    final existingCountsBySite = <int, int>{};
    final existingTitlesBySite = <int, Set<String>>{};
    for (final c in existingChallenges) {
      existingCountsBySite[c.heritageSiteId] =
          (existingCountsBySite[c.heritageSiteId] ?? 0) + 1;
      existingTitlesBySite
          .putIfAbsent(c.heritageSiteId, () => <String>{})
          .add(c.title.trim().toLowerCase());
    }

    // Load raw UNESCO JSON metadata (criteria, transboundary, image author) if present.
    final rawByUnescoId = <String, Map<String, dynamic>>{};
    final file = File(jsonPath);
    if (await file.exists()) {
      try {
        final decoded = jsonDecode(await file.readAsString());
        if (decoded is List) {
          for (final item in decoded) {
            if (item is Map) {
              final idNo = item['id_no']?.toString().trim();
              if (idNo != null && idNo.isNotEmpty) {
                rawByUnescoId[idNo] = Map<String, dynamic>.from(item);
              }
            }
          }
        }
      } catch (e) {
        session.log(
          'UnescoQuizSeeder: unable to parse $jsonPath ($e); falling back to DB metadata.',
          level: LogLevel.warning,
        );
      }
    }

    // Build distractor pools from verified UNESCO records.
    final countriesByRegion = <String, List<String>>{};
    final allCountries = <String>{};
    final siteNamesByRegion = <String, List<String>>{};
    final allSiteNames = <String>[];

    for (final s in mainSites) {
      final reg = (s.region ?? 'Global').trim();
      final country = s.country.trim();
      if (country.isNotEmpty && !country.contains(',')) {
        allCountries.add(country);
        countriesByRegion.putIfAbsent(reg, () => <String>[]);
        if (!countriesByRegion[reg]!.contains(country)) {
          countriesByRegion[reg]!.add(country);
        }
      }
      siteNamesByRegion.putIfAbsent(reg, () => <String>[]).add(s.name);
      allSiteNames.add(s.name);
    }
    final allCountryList = allCountries.toList()..sort();

    final toInsert = <Challenge>[];
    final now = DateTime.now().toUtc();

    for (final site in mainSites) {
      final siteId = site.id;
      if (siteId == null) continue;
      final existingCount = existingCountsBySite[siteId] ?? 0;
      if (existingCount >= 3) {
        // Preserve existing handcrafted challenges (e.g. Indian sites).
        continue;
      }

      final raw = site.unescoId != null ? rawByUnescoId[site.unescoId!] : null;
      final existingTitles = existingTitlesBySite[siteId] ?? <String>{};
      final generated = _buildChallengesForSite(
        site: site,
        raw: raw,
        countriesByRegion: countriesByRegion,
        allCountries: allCountryList,
        siteNamesByRegion: siteNamesByRegion,
        allSiteNames: allSiteNames,
        now: now,
      );

      for (final ch in generated) {
        if (!existingTitles.contains(ch.title.trim().toLowerCase())) {
          toInsert.add(ch);
          existingTitles.add(ch.title.trim().toLowerCase());
        }
      }
    }

    if (toInsert.isEmpty) return 0;

    // Batch insert in chunks of 500 for PostgreSQL speed and memory safety.
    const chunkSize = 500;
    for (var i = 0; i < toInsert.length; i += chunkSize) {
      final end = (i + chunkSize).clamp(0, toInsert.length);
      await Challenge.db.insert(session, toInsert.sublist(i, end));
    }

    session.log(
      'UnescoQuizSeeder: inserted ${toInsert.length} verified UNESCO challenges.',
      level: LogLevel.info,
    );
    return toInsert.length;
  }

  /// Computes a live coverage and quality report across all active heritage sites.
  static Future<ContentCoverageReport> getContentCoverageReport(
    Session session,
  ) async {
    final allSites = await HeritageSite.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );
    final allChallenges = await Challenge.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );

    final mainSites = allSites.where((s) => !s.isComponent).toList();
    final mainSiteIds = mainSites.map((s) => s.id).whereType<int>().toSet();

    final challengesBySite = <int, List<Challenge>>{};
    var duplicateCount = 0;
    var invalidCount = 0;
    final seenPrompts = <String>{};

    for (final c in allChallenges) {
      challengesBySite
          .putIfAbsent(c.heritageSiteId, () => <Challenge>[])
          .add(c);
      final key = '${c.heritageSiteId}::${c.prompt.trim().toLowerCase()}';
      if (!seenPrompts.add(key)) {
        duplicateCount++;
      }
      if (c.prompt.trim().isEmpty ||
          ((c.type == ChallengeType.quiz || c.type == ChallengeType.riddle) &&
              (c.expectedAnswer == null || c.expectedAnswer!.trim().isEmpty))) {
        invalidCount++;
      }
    }

    var withThreeQuiz = 0;
    var withExpeditionContent = 0;
    var withExpeditionOnly = 0;
    var missingImages = 0;
    var awaitingContent = 0;

    for (final site in mainSites) {
      final sid = site.id;
      if (sid == null) continue;
      if (site.externalImageUrl == null ||
          site.externalImageUrl!.trim().isEmpty) {
        missingImages++;
      }
      final list = challengesBySite[sid] ?? const <Challenge>[];
      final quizCount = list
          .where(
            (c) =>
                (c.type == ChallengeType.quiz ||
                    c.type == ChallengeType.riddle) &&
                c.mode != 'expedition_only',
          )
          .length;
      final totalQuizAndRiddle = list
          .where(
            (c) =>
                c.type == ChallengeType.quiz || c.type == ChallengeType.riddle,
          )
          .length;
      if (quizCount >= 3 || totalQuizAndRiddle >= 3) {
        withThreeQuiz++;
      } else {
        awaitingContent++;
      }
      if (totalQuizAndRiddle >= 1) {
        withExpeditionContent++;
      }
      if (list.any((c) => c.mode == 'expedition_only')) {
        withExpeditionOnly++;
      }
    }

    return ContentCoverageReport(
      totalSites: allSites.length,
      totalMainSites: mainSiteIds.length,
      sitesWithAtLeastThreeQuizChallenges: withThreeQuiz,
      sitesWithExpeditionContent: withExpeditionContent,
      sitesWithExpeditionOnlyChallenges: withExpeditionOnly,
      sitesMissingImages: missingImages,
      sitesAwaitingContentGeneration: awaitingContent,
      totalChallenges: allChallenges.length,
      duplicateQuestionsCount: duplicateCount,
      invalidQuestionsCount: invalidCount,
      generatedAt: DateTime.now().toUtc(),
    );
  }

  static List<Challenge> _buildChallengesForSite({
    required HeritageSite site,
    required Map<String, dynamic>? raw,
    required Map<String, List<String>> countriesByRegion,
    required List<String> allCountries,
    required Map<String, List<String>> siteNamesByRegion,
    required List<String> allSiteNames,
    required DateTime now,
  }) {
    final siteId = site.id!;
    final seedInt = int.tryParse(site.unescoId ?? '') ?? siteId;
    final rng = Random(seedInt);

    final category =
        (site.unescoCategory ?? raw?['category']?.toString() ?? 'Cultural')
            .trim();
    final region = (site.region ?? raw?['region']?.toString() ?? 'Global')
        .trim();
    final year =
        site.yearInscribed ??
        int.tryParse(raw?['date_inscribed']?.toString() ?? '');
    final criteriaRaw = raw?['criteria_txt']?.toString().trim() ?? '';
    final isTransboundary =
        raw?['transboundary'] == true ||
        raw?['transboundary']?.toString().toLowerCase() == 'true' ||
        site.country.contains(',');
    final imageUrl = site.externalImageUrl?.trim();
    final imageAuthor = raw?['main_image_author']?.toString().trim();
    final sourceAttrib = (imageAuthor != null && imageAuthor.isNotEmpty)
        ? '$_unescoSourceAttribution • Image: $imageAuthor'
        : _unescoSourceAttribution;

    final firstSentence = _firstSentence(site.description);
    final challenges = <Challenge>[];
    var orderIdx = 1;

    // 1. Geography / Country identification (Multiple Choice, Shared)
    final countryOptions = _pickCountryDistractors(
      correctCountry: site.country,
      region: region,
      countriesByRegion: countriesByRegion,
      allCountries: allCountries,
      rng: rng,
    );
    challenges.add(
      Challenge(
        heritageSiteId: siteId,
        title: 'Location of ${site.name}',
        prompt: isTransboundary
            ? '"${site.name}" is a transboundary UNESCO World Heritage property. Which countries share this site?'
            : 'In which country is the UNESCO World Heritage site "${site.name}" located?',
        type: ChallengeType.quiz,
        difficulty: isTransboundary ? 3 : 1,
        xpReward: 50,
        hint: 'UNESCO Region: $region',
        expectedAnswer: site.country,
        optionsJson: jsonEncode(countryOptions),
        explanation:
            '${site.name} is located in ${site.country} ($region). $firstSentence',
        sourceAttribution: _unescoSourceAttribution,
        mode: 'shared',
        challengeSubtype: 'multiple_choice',
        isActive: true,
        orderIndex: orderIdx++,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // 2. UNESCO Inscription Year or Criteria Significance (Multiple Choice, Shared)
    final matchedCriteria = _extractCriteria(criteriaRaw);
    if (matchedCriteria.isNotEmpty && seedInt.isEven) {
      final chosenCode = matchedCriteria.first;
      final correctMeaning = _criteriaMeanings[chosenCode]!;
      final distractors =
          _criteriaMeanings.entries
              .where((e) => !matchedCriteria.contains(e.key))
              .map((e) => e.value)
              .toList()
            ..shuffle(rng);
      final opts = <String>[correctMeaning, ...distractors.take(3)]
        ..shuffle(rng);
      challenges.add(
        Challenge(
          heritageSiteId: siteId,
          title: 'UNESCO Criteria: ${site.name}',
          prompt:
              'Under official UNESCO World Heritage criterion $chosenCode, what key distinction earned "${site.name}" its inscription?',
          type: ChallengeType.quiz,
          difficulty: 2,
          xpReward: 75,
          hint:
              'Category: $category${year != null ? ' • Inscribed $year' : ''}',
          expectedAnswer: correctMeaning,
          optionsJson: jsonEncode(opts),
          explanation:
              '${site.name} was inscribed${year != null ? ' in $year' : ''} under UNESCO criteria $criteriaRaw ($category), including $chosenCode: $correctMeaning.',
          sourceAttribution: _unescoSourceAttribution,
          mode: 'shared',
          challengeSubtype: 'multiple_choice',
          isActive: true,
          orderIndex: orderIdx++,
          createdAt: now,
          updatedAt: now,
        ),
      );
    } else if (year != null) {
      final yearOptions = _pickYearDistractors(year, rng);
      challenges.add(
        Challenge(
          heritageSiteId: siteId,
          title: 'Inscription Era: ${site.name}',
          prompt:
              'In what year was "${site.name}" (${site.country}) inscribed on the UNESCO World Heritage List?',
          type: ChallengeType.quiz,
          difficulty: 2,
          xpReward: 75,
          hint: 'Category: $category • Region: $region',
          expectedAnswer: '$year',
          optionsJson: jsonEncode(yearOptions),
          explanation:
              'UNESCO inscribed ${site.name} in $year as a $category World Heritage property. $firstSentence',
          sourceAttribution: _unescoSourceAttribution,
          mode: 'shared',
          challengeSubtype: 'multiple_choice',
          isActive: true,
          orderIndex: orderIdx++,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    // 3. True/False classification or transboundary verification (Shared)
    final bool askFalse = seedInt % 3 == 0;
    final String altCategory = category == 'Cultural'
        ? 'Natural'
        : (category == 'Natural' ? 'Cultural' : 'Natural');
    final shownCategory = askFalse ? altCategory : category;
    challenges.add(
      Challenge(
        heritageSiteId: siteId,
        title: 'Heritage Classification: ${site.name}',
        prompt:
            'True or False: "${site.name}" in ${site.country} is officially classified by UNESCO as a $shownCategory World Heritage site.',
        type: ChallengeType.quiz,
        difficulty: 1,
        xpReward: 50,
        hint:
            'Consider whether the site is recognized for cultural monuments, natural ecosystems, or both.',
        expectedAnswer: askFalse ? 'False' : 'True',
        optionsJson: jsonEncode(['True', 'False']),
        explanation:
            '${askFalse ? 'False' : 'True'} — ${site.name} is officially designated as a $category World Heritage property${criteriaRaw.isNotEmpty ? ' (Criteria: $criteriaRaw)' : ''}.',
        sourceAttribution: _unescoSourceAttribution,
        mode: 'shared',
        challengeSubtype: 'true_false',
        isActive: true,
        orderIndex: orderIdx++,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // 4. Verified Image Identification Challenge (when externalImageUrl exists)
    if (imageUrl != null && imageUrl.isNotEmpty) {
      final siteOpts = _pickSiteDistractors(
        correctName: site.name,
        region: region,
        siteNamesByRegion: siteNamesByRegion,
        allSiteNames: allSiteNames,
        rng: rng,
      );
      challenges.add(
        Challenge(
          heritageSiteId: siteId,
          title: 'Visual Recognition: ${site.name}',
          prompt:
              'Examine this verified UNESCO photograph from $region ($category Heritage). Which World Heritage site is depicted?',
          type: ChallengeType.quiz,
          difficulty: 2,
          xpReward: 85,
          hint:
              'Country: ${site.country}${year != null ? ' • Inscribed $year' : ''}',
          expectedAnswer: site.name,
          optionsJson: jsonEncode(siteOpts),
          referenceImageUrl: imageUrl,
          explanation:
              'This photograph depicts ${site.name} in ${site.country}. $firstSentence',
          sourceAttribution: sourceAttrib,
          mode: 'shared',
          challengeSubtype: 'image_identification',
          isActive: true,
          orderIndex: orderIdx++,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    // 5. Historical Mystery / Riddle (Shared if <3 challenges so far, else Expedition/Shared)
    final maskedClue = _maskSiteName(firstSentence, site.name);
    final riddleOpts = _pickSiteDistractors(
      correctName: site.name,
      region: region,
      siteNamesByRegion: siteNamesByRegion,
      allSiteNames: allSiteNames,
      rng: rng,
    );
    challenges.add(
      Challenge(
        heritageSiteId: siteId,
        title: 'Historical Mystery: ${site.name}',
        prompt:
            'Clue ($region${year != null ? ', inscribed $year' : ''}): "$maskedClue" — Identify this UNESCO World Heritage property.',
        type: ChallengeType.riddle,
        difficulty: 3,
        xpReward: 100,
        hint: 'Located in ${site.country} ($category).',
        expectedAnswer: site.name,
        optionsJson: jsonEncode(riddleOpts),
        explanation:
            'The clue describes ${site.name} in ${site.country}${year != null ? ', inscribed in $year' : ''}.',
        sourceAttribution: _unescoSourceAttribution,
        mode: challenges.length < 3 ? 'shared' : 'expedition_only',
        challengeSubtype: 'mystery',
        isActive: true,
        orderIndex: orderIdx++,
        createdAt: now,
        updatedAt: now,
      ),
    );

    // 6. Expedition-only Rapid-Fire round
    challenges.add(
      Challenge(
        heritageSiteId: siteId,
        title: 'Rapid-Fire: ${site.name}',
        prompt:
            'True or False: "${site.name}" is located in the UNESCO "$region" region${isTransboundary ? ' and spans more than one country' : ''}.',
        type: ChallengeType.quiz,
        difficulty: 1,
        xpReward: 60,
        hint: 'Check the continent/UNESCO region for ${site.country}.',
        expectedAnswer: 'True',
        optionsJson: jsonEncode(['True', 'False']),
        explanation:
            'True — ${site.name} is situated in ${site.country} within the $region UNESCO region.',
        sourceAttribution: _unescoSourceAttribution,
        mode: 'expedition_only',
        challengeSubtype: 'rapid_fire',
        isActive: true,
        orderIndex: orderIdx++,
        createdAt: now,
        updatedAt: now,
      ),
    );

    return challenges;
  }

  static String _firstSentence(String text) {
    final clean = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (clean.isEmpty) return '';
    final match = RegExp(r'^(.+?[.!?])(?:\s|$)').firstMatch(clean);
    final sentence = match?.group(1) ?? clean;
    if (sentence.length <= 240) return sentence;
    return '${sentence.substring(0, 237).trimRight()}...';
  }

  static String _maskSiteName(String text, String siteName) {
    if (text.isEmpty) return 'A landmark of global cultural and natural value.';
    var masked = text.replaceAll(
      RegExp(RegExp.escape(siteName), caseSensitive: false),
      'this heritage site',
    );
    // Also mask first significant word if multi-word unique title appears.
    final words = siteName.split(RegExp(r'\s+')).where((w) => w.length >= 6);
    for (final w in words.take(2)) {
      masked = masked.replaceAll(
        RegExp('\\b${RegExp.escape(w)}\\b', caseSensitive: false),
        '[redacted]',
      );
    }
    return masked;
  }

  static List<String> _extractCriteria(String criteriaRaw) {
    if (criteriaRaw.isEmpty) return const [];
    final matches = RegExp(r'\([ivx]+\)').allMatches(criteriaRaw.toLowerCase());
    return matches
        .map((m) => m.group(0)!)
        .where(_criteriaMeanings.containsKey)
        .toSet()
        .toList();
  }

  static List<String> _pickCountryDistractors({
    required String correctCountry,
    required String region,
    required Map<String, List<String>> countriesByRegion,
    required List<String> allCountries,
    required Random rng,
  }) {
    final pool =
        <String>[
              ...(countriesByRegion[region] ?? const <String>[]),
              ...allCountries,
            ]
            .where((c) => c.toLowerCase() != correctCountry.toLowerCase())
            .toSet()
            .toList();
    pool.shuffle(rng);
    final options = <String>[correctCountry, ...pool.take(3)];
    options.shuffle(rng);
    return options;
  }

  static List<String> _pickYearDistractors(int year, Random rng) {
    final set = <int>{year};
    const offsets = [-12, -7, -4, 4, 6, 11, 15];
    final shuffledOffsets = [...offsets]..shuffle(rng);
    for (final off in shuffledOffsets) {
      if (set.length >= 4) break;
      final candidate = (year + off).clamp(1978, 2026);
      set.add(candidate);
    }
    var fallback = 1980;
    while (set.length < 4 && fallback <= 2026) {
      set.add(fallback++);
    }
    final list = set.map((y) => '$y').toList()..shuffle(rng);
    return list;
  }

  static List<String> _pickSiteDistractors({
    required String correctName,
    required String region,
    required Map<String, List<String>> siteNamesByRegion,
    required List<String> allSiteNames,
    required Random rng,
  }) {
    final pool =
        <String>[
              ...(siteNamesByRegion[region] ?? const <String>[]),
              ...allSiteNames,
            ]
            .where((n) => n.toLowerCase() != correctName.toLowerCase())
            .toSet()
            .toList();
    pool.shuffle(rng);
    final options = <String>[correctName, ...pool.take(3)];
    options.shuffle(rng);
    return options;
  }
}
