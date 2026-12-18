import 'dart:async';
import 'dart:convert';
import 'dart:ui' as ui;

import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../theme/anveshan_theme.dart';
import '../utils/map_style_loader.dart';
import 'anveshan_widgets.dart';
import 'street_imagery_section.dart';

/// Lobby itinerary & voting widget supporting suggestions, votes, and host ordering.
class ExpeditionItineraryCard extends StatelessWidget {
  final List<ExpeditionDestinationInfo> destinations;
  final List<HeritageSite> allSites;
  final bool isHost;
  final bool busy;
  final ValueChanged<int> onSuggestSite;
  final ValueChanged<int> onToggleVote;
  final ValueChanged<List<int>> onConfirmItinerary;

  const ExpeditionItineraryCard({
    super.key,
    required this.destinations,
    required this.allSites,
    required this.isHost,
    required this.busy,
    required this.onSuggestSite,
    required this.onToggleVote,
    required this.onConfirmItinerary,
  });

  @override
  Widget build(BuildContext context) {
    final selected = destinations.where((d) => d.isSelected).toList()
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
    final suggested = destinations.where((d) => !d.isSelected).toList()
      ..sort((a, b) => b.voteCount.compareTo(a.voteCount));
    final existingIds = destinations.map((d) => d.heritageSiteId).toSet();
    final availableToSuggest = allSites
        .where((s) => s.id != null && !existingIds.contains(s.id))
        .toList();

    return GoldCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.route, color: AnveshanTheme.gold, size: 18),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Expedition Itinerary (${selected.length} selected)',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (selected.isNotEmpty) ...[
            const Text(
              'CONFIRMED STOPS',
              style: TextStyle(
                color: AnveshanTheme.gold,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            ...selected.asMap().entries.map((entry) {
              final idx = entry.key;
              final d = entry.value;
              return _DestinationRow(
                dest: d,
                stopNumber: idx + 1,
                isHost: isHost,
                busy: busy,
                canMoveUp: isHost && idx > 0,
                canMoveDown: isHost && idx < selected.length - 1,
                onToggleVote: () => onToggleVote(d.heritageSiteId),
                onMoveUp: () {
                  final ids = selected.map((e) => e.heritageSiteId).toList();
                  final tmp = ids[idx - 1];
                  ids[idx - 1] = ids[idx];
                  ids[idx] = tmp;
                  onConfirmItinerary(ids);
                },
                onMoveDown: () {
                  final ids = selected.map((e) => e.heritageSiteId).toList();
                  final tmp = ids[idx + 1];
                  ids[idx + 1] = ids[idx];
                  ids[idx] = tmp;
                  onConfirmItinerary(ids);
                },
                onToggleSelected: selected.length > 1
                    ? () {
                        final ids = selected
                            .map((e) => e.heritageSiteId)
                            .where((id) => id != d.heritageSiteId)
                            .toList();
                        onConfirmItinerary(ids);
                      }
                    : null,
              );
            }),
          ],
          if (suggested.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Text(
              'SUGGESTED BY PARTY',
              style: TextStyle(
                color: AnveshanTheme.muted,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            ...suggested.map(
              (d) => _DestinationRow(
                dest: d,
                isHost: isHost,
                busy: busy,
                canMoveUp: false,
                canMoveDown: false,
                onToggleVote: () => onToggleVote(d.heritageSiteId),
                onToggleSelected: isHost
                    ? () {
                        final ids = [
                          ...selected.map((e) => e.heritageSiteId),
                          d.heritageSiteId,
                        ];
                        onConfirmItinerary(ids);
                      }
                    : null,
              ),
            ),
          ],
          if (availableToSuggest.isNotEmpty) ...[
            const SizedBox(height: 10),
            DropdownButtonFormField<int>(
              key: ValueKey('suggest-${availableToSuggest.length}'),
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Suggest Another Heritage Site',
              ),
              items: availableToSuggest
                  .map(
                    (s) => DropdownMenuItem<int>(
                      value: s.id!,
                      child: Text(
                        '${s.name} (${s.city})',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: busy
                  ? null
                  : (siteId) {
                      if (siteId != null) onSuggestSite(siteId);
                    },
            ),
          ],
        ],
      ),
    );
  }
}

class _DestinationRow extends StatelessWidget {
  final ExpeditionDestinationInfo dest;
  final int? stopNumber;
  final bool isHost;
  final bool busy;
  final bool canMoveUp;
  final bool canMoveDown;
  final VoidCallback onToggleVote;
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;
  final VoidCallback? onToggleSelected;

  const _DestinationRow({
    required this.dest,
    this.stopNumber,
    required this.isHost,
    required this.busy,
    required this.canMoveUp,
    required this.canMoveDown,
    required this.onToggleVote,
    this.onMoveUp,
    this.onMoveDown,
    this.onToggleSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AnveshanTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: dest.isSelected
              ? AnveshanTheme.gold.withValues(alpha: 0.45)
              : AnveshanTheme.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (stopNumber != null)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: AnveshanTheme.gold,
                    foregroundColor: AnveshanTheme.surface,
                    child: Text(
                      '$stopNumber',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dest.siteName,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    Text(
                      '${dest.city}, ${dest.state} • by @${dest.suggestedByUsername}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              ActionChip(
                avatar: Icon(
                  dest.votedByMe ? Icons.thumb_up : Icons.thumb_up_outlined,
                  size: 14,
                  color: dest.votedByMe
                      ? AnveshanTheme.goldBright
                      : AnveshanTheme.muted,
                ),
                label: Text('${dest.voteCount}'),
                onPressed: busy ? null : onToggleVote,
              ),
            ],
          ),
          if (dest.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              dest.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
          if (isHost) ...[
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: [
                if (canMoveUp && onMoveUp != null)
                  OutlinedButton.icon(
                    onPressed: busy ? null : onMoveUp,
                    icon: const Icon(Icons.arrow_upward, size: 14),
                    label: const Text('Up'),
                  ),
                if (canMoveDown && onMoveDown != null)
                  OutlinedButton.icon(
                    onPressed: busy ? null : onMoveDown,
                    icon: const Icon(Icons.arrow_downward, size: 14),
                    label: const Text('Down'),
                  ),
                if (onToggleSelected != null)
                  OutlinedButton(
                    onPressed: busy ? null : onToggleSelected,
                    child: Text(dest.isSelected ? 'Remove Stop' : 'Add Stop'),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Shared Intro / Video / Historical Discovery stage view.
class ExpeditionDiscoveryStageView extends StatelessWidget {
  final ExpeditionStage stage;
  final HeritageDetailBundle? bundle;
  final bool loading;

  const ExpeditionDiscoveryStageView({
    super.key,
    required this.stage,
    required this.bundle,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    if (loading || bundle == null) {
      return const AnveshanLoadingView(
        message: 'Loading heritage discovery...',
      );
    }
    final b = bundle!;
    final enrichment = b.enrichment;
    final featured = b.gallery.isNotEmpty ? b.gallery.first : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (stage == ExpeditionStage.heritageIntro) ...[
          if (featured != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  featured.thumbnailUrl,
                  fit: BoxFit.cover,
                  cacheWidth: 900,
                  errorBuilder: (_, _, _) => Container(
                    color: AnveshanTheme.surfaceElevated,
                    child: const Icon(
                      Icons.account_balance,
                      color: AnveshanTheme.goldDim,
                      size: 48,
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 12),
          GoldCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  b.site.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 4),
                Text(
                  '${b.site.city}, ${b.site.state}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (enrichment?.constructionPeriod != null)
                      StatusBadge(
                        label: enrichment!.constructionPeriod!,
                        color: AnveshanTheme.gold,
                      ),
                    if (enrichment?.historicalEra != null)
                      StatusBadge(
                        label: enrichment!.historicalEra!,
                        color: AnveshanTheme.info,
                      ),
                    if (enrichment?.unescoDesignation != null)
                      StatusBadge(
                        label: enrichment!.unescoDesignation!,
                        color: AnveshanTheme.success,
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(enrichment?.summary ?? b.site.description),
                if (featured != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    featured.attributionText,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ] else if (stage == ExpeditionStage.heritageVideo) ...[
          GoldCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Street & Media Exploration — ${b.site.name}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  'No verified public Commons video clip was attached for this monument; explore street-level Mapillary imagery and Wikimedia Commons photography below.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          StreetImagerySection(
            items: b.streetImagery,
            notice: b.streetImageryNotice,
          ),
        ] else ...[
          GoldCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Historical Facts — ${b.site.name}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                if (b.verifiedFacts.isEmpty)
                  Text(
                    enrichment?.summary ?? b.site.description,
                  )
                else
                  ...b.verifiedFacts.map(
                    (f) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            f.title,
                            style: const TextStyle(
                              color: AnveshanTheme.goldBright,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(f.content),
                          if (f.sourceTitle.isNotEmpty)
                            Text(
                              'Source: ${f.sourceTitle}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Synchronized Team Quiz stage view with server-authoritative countdown & reveal.
class ExpeditionTeamQuizStageView extends StatefulWidget {
  final Challenge? challenge;
  final ExpeditionState gameState;
  final int myProfileId;
  final int totalMembers;
  final bool busy;
  final ValueChanged<String> onSubmitAnswer;

  const ExpeditionTeamQuizStageView({
    super.key,
    required this.challenge,
    required this.gameState,
    required this.myProfileId,
    required this.totalMembers,
    required this.busy,
    required this.onSubmitAnswer,
  });

  @override
  State<ExpeditionTeamQuizStageView> createState() =>
      _ExpeditionTeamQuizStageViewState();
}

class _ExpeditionTeamQuizStageViewState
    extends State<ExpeditionTeamQuizStageView> {
  final _answerController = TextEditingController();
  Timer? _timer;
  final ValueNotifier<int> _secondsLeft = ValueNotifier<int>(30);

  @override
  void initState() {
    super.initState();
    _syncTimer();
  }

  @override
  void didUpdateWidget(covariant ExpeditionTeamQuizStageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.challenge?.id != widget.challenge?.id) {
      _answerController.clear();
      _syncTimer();
    }
  }

  void _syncTimer() {
    _timer?.cancel();
    DateTime? expiresAt;
    try {
      if (widget.gameState.stageDataJson != null) {
        final map = jsonDecode(widget.gameState.stageDataJson!) as Map;
        final raw = map['roundExpiresAt']?.toString();
        if (raw != null) expiresAt = DateTime.tryParse(raw);
      }
    } catch (_) {}
    expiresAt ??= widget.gameState.stageStartedAt.add(
      const Duration(seconds: 30),
    );
    final target = expiresAt;
    void tick() {
      final left = target.difference(DateTime.now().toUtc()).inSeconds;
      _secondsLeft.value = left < 0 ? 0 : left;
    }

    tick();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => tick());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _secondsLeft.dispose();
    _answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.challenge;
    if (c == null) {
      return const AnveshanLoadingView(message: 'Loading team quiz...');
    }

    Map<String, dynamic> meta = {};
    try {
      if (widget.gameState.stageDataJson != null) {
        meta = Map<String, dynamic>.from(
          jsonDecode(widget.gameState.stageDataJson!) as Map,
        );
      }
    } catch (_) {}

    final answeredIds =
        (meta['answeredProfileIds'] as List?)
            ?.map((e) => (e as num).toInt())
            .toSet() ??
        <int>{};
    final iAnswered = answeredIds.contains(widget.myProfileId);
    final revealed = meta['revealed'] == true;
    final correctAnswer = meta['correctAnswer']?.toString();
    final explanation = meta['explanation']?.toString();
    final sourceAttribution = meta['sourceAttribution']?.toString();
    final roundNum = meta['roundNumber'] ?? 1;
    final totalQ = meta['totalQuestions'] ?? 1;

    var options = <String>[];
    if (c.optionsJson != null && c.optionsJson!.isNotEmpty) {
      try {
        final decoded = jsonDecode(c.optionsJson!);
        if (decoded is List) {
          options = decoded.map((e) => e.toString()).toList();
        }
      } catch (_) {}
    }

    return GoldCard(
      highlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(
                label: 'QUESTION $roundNum / $totalQ',
                color: AnveshanTheme.goldBright,
              ),
              const SizedBox(width: 8),
              StatusBadge(
                label: '${answeredIds.length}/${widget.totalMembers} ANSWERED',
                color: AnveshanTheme.info,
              ),
              const Spacer(),
              ValueListenableBuilder<int>(
                valueListenable: _secondsLeft,
                builder: (_, s, _) => StatusBadge(
                  label: '${s}s',
                  color: s <= 5 ? AnveshanTheme.danger : AnveshanTheme.gold,
                  icon: Icons.timer_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (c.challengeSubtype != null && c.challengeSubtype!.isNotEmpty) ...[
            StatusBadge(
              label: c.challengeSubtype!.replaceAll('_', ' ').toUpperCase(),
              color: c.mode == 'expedition_only'
                  ? AnveshanTheme.primaryBlue
                  : AnveshanTheme.info,
            ),
            const SizedBox(height: 8),
          ],
          if (c.referenceImageUrl != null &&
              c.referenceImageUrl!.isNotEmpty) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                c.referenceImageUrl!,
                height: 160,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
            const SizedBox(height: 10),
          ],
          Text(c.title, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(c.prompt),
          const SizedBox(height: 12),
          if (options.isNotEmpty) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options
                  .map(
                    (opt) => ChoiceChip(
                      label: Text(opt),
                      selected: _answerController.text == opt,
                      onSelected: (iAnswered || widget.busy)
                          ? null
                          : (_) => setState(() => _answerController.text = opt),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
          ],
          TextField(
            controller: _answerController,
            enabled: !iAnswered && !widget.busy,
            decoration: const InputDecoration(labelText: 'Your Team Answer'),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: (iAnswered || widget.busy)
                  ? null
                  : () => widget.onSubmitAnswer(_answerController.text),
              icon: const Icon(Icons.send),
              label: Text(iAnswered ? 'Answer Locked' : 'Submit Answer'),
            ),
          ),
          if (revealed && correctAnswer != null) ...[
            const SizedBox(height: 12),
            StatusBadge(
              label: 'Answer: $correctAnswer',
              color: AnveshanTheme.success,
              icon: Icons.check_circle,
            ),
            if (explanation != null && explanation.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                explanation,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            if (sourceAttribution != null && sourceAttribution.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                'Source: $sourceAttribution',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AnveshanTheme.muted),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

/// Multiplayer GeoGuessr stage view with Mapillary / Commons clue & MapLibre pin.
class ExpeditionGeoGuessrStageView extends StatefulWidget {
  final ExpeditionState gameState;
  final int myProfileId;
  final int totalMembers;
  final bool busy;
  final void Function(double lat, double lon) onSubmitGuess;
  final Widget? mapOverride;

  const ExpeditionGeoGuessrStageView({
    super.key,
    required this.gameState,
    required this.myProfileId,
    required this.totalMembers,
    required this.busy,
    required this.onSubmitGuess,
    this.mapOverride,
  });

  @override
  State<ExpeditionGeoGuessrStageView> createState() =>
      _ExpeditionGeoGuessrStageViewState();
}

class _ExpeditionGeoGuessrStageViewState
    extends State<ExpeditionGeoGuessrStageView> {
  static const String _pinId = 'anveshan-exp-pin';
  static Uint8List? _cachedPinBytes;
  String _styleString = MapStyleLoader.fallbackUrl;
  MapLibreMapController? _controller;
  Symbol? _pinSymbol;
  LatLng? _pin;
  bool _styleReady = false;

  @override
  void initState() {
    super.initState();
    unawaited(_initStyle());
  }

  Future<void> _initStyle() async {
    final s = await MapStyleLoader.loadDarkWorldStyle();
    if (!mounted) return;
    setState(() => _styleString = s);
  }

  Future<Uint8List> _renderPinPng() async {
    const size = 64.0;
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    final fill = ui.Paint()..color = const ui.Color(0xFF087EFF);
    final stroke = ui.Paint()
      ..color = const ui.Color(0xFFFFFFFF)
      ..style = ui.PaintingStyle.stroke
      ..strokeWidth = 3.0;
    final center = const ui.Offset(size / 2, size * 0.38);
    final path = ui.Path()
      ..moveTo(size / 2, size * 0.92)
      ..quadraticBezierTo(size * 0.14, size * 0.54, size * 0.18, size * 0.36)
      ..arcToPoint(
        ui.Offset(size * 0.82, size * 0.36),
        radius: const ui.Radius.circular(size * 0.32),
      )
      ..quadraticBezierTo(size * 0.86, size * 0.54, size / 2, size * 0.92)
      ..close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
    canvas.drawCircle(
      center,
      size * 0.13,
      ui.Paint()..color = const ui.Color(0xFFFFFFFF),
    );
    final img = await recorder.endRecording().toImage(
      size.toInt(),
      size.toInt(),
    );
    final data = await img.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  }

  Future<void> _onTap(LatLng coords) async {
    setState(() => _pin = coords);
    await _syncPinSymbol();
  }

  Future<void> _syncPinSymbol() async {
    final ctrl = _controller;
    final coords = _pin;
    if (ctrl == null || !_styleReady || coords == null) return;
    if (_pinSymbol != null) {
      await ctrl.updateSymbol(_pinSymbol!, SymbolOptions(geometry: coords));
    } else {
      _pinSymbol = await ctrl.addSymbol(
        SymbolOptions(
          geometry: coords,
          iconImage: _pinId,
          iconSize: 0.72,
          iconAnchor: 'bottom',
          draggable: true,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> meta = {};
    try {
      if (widget.gameState.stageDataJson != null) {
        meta = Map<String, dynamic>.from(
          jsonDecode(widget.gameState.stageDataJson!) as Map,
        );
      }
    } catch (_) {}

    final imageUrl = meta['imageUrl']?.toString();
    final isPano = meta['isPanoramic'] == true;
    final source = meta['imagerySource']?.toString() ?? 'Heritage Photo';
    final attribution = meta['attribution']?.toString();
    final submittedIds =
        (meta['submittedProfileIds'] as List?)
            ?.map((e) => (e as num).toInt())
            .toSet() ??
        <int>{};
    final iSubmitted = submittedIds.contains(widget.myProfileId);

    return GoldCard(
      highlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              StatusBadge(
                label: isPano
                    ? '360° PANORAMA'
                    : (source == 'Mapillary'
                          ? 'STREET PHOTO'
                          : 'HERITAGE PHOTOGRAPH'),
                color: AnveshanTheme.goldBright,
              ),
              const Spacer(),
              StatusBadge(
                label: '${submittedIds.length}/${widget.totalMembers} PINNED',
                color: AnveshanTheme.info,
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (imageUrl != null && imageUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  cacheWidth: 800,
                  errorBuilder: (_, _, _) => const Center(
                    child: Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
            )
          else
            const Text(
              'No imagery available for this round; place your best geographic guess on the map below.',
            ),
          if (attribution != null && attribution.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(attribution, style: Theme.of(context).textTheme.bodySmall),
          ],
          const SizedBox(height: 12),
          SizedBox(
            height: 200,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child:
                  widget.mapOverride ??
                  MapLibreMap(
                    styleString: _styleString,
                    initialCameraPosition: const CameraPosition(
                      target: LatLng(20.0, 0.0),
                      zoom: 1.5,
                    ),
                    androidView: const AndroidMapView(
                      surface: AndroidMapSurface.textureView,
                      composition: AndroidComposition.hybridComposition,
                    ),
                    symbolPlacementTransitionsEnabled: false,
                    scrollGesturesEnabled: true,
                    zoomGesturesEnabled: true,
                    rotateGesturesEnabled: true,
                    tiltGesturesEnabled: true,
                    doubleClickZoomEnabled: true,
                    dragEnabled: true,
                    gestureRecognizers: {
                      Factory<OneSequenceGestureRecognizer>(
                        () => EagerGestureRecognizer(),
                      ),
                    },
                    onMapCreated: (c) {
                      _controller = c;
                      c.onFeatureDrag.add(
                        (
                          point,
                          origin,
                          current,
                          delta,
                          id,
                          annotation,
                          eventType,
                        ) {
                          if (!iSubmitted && !widget.busy && mounted) {
                            setState(() => _pin = current);
                          }
                        },
                      );
                    },
                    onStyleLoadedCallback: () async {
                      _styleReady = true;
                      final ctrl = _controller;
                      if (ctrl != null) {
                        _cachedPinBytes ??= await _renderPinPng();
                        await ctrl.addImage(_pinId, _cachedPinBytes!);
                      }
                      await _syncPinSymbol();
                    },
                    onMapClick: (_, coords) {
                      if (!iSubmitted && !widget.busy) _onTap(coords);
                    },
                  ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            _pin == null
                ? 'Tap anywhere on the map to place your pin (within 1.0 km = CORRECT).'
                : 'Pinned: ${_pin!.latitude.toStringAsFixed(4)}, '
                      '${_pin!.longitude.toStringAsFixed(4)} (within 1.0 km = CORRECT)',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: (iSubmitted || widget.busy || _pin == null)
                  ? null
                  : () => widget.onSubmitGuess(_pin!.latitude, _pin!.longitude),
              icon: const Icon(Icons.pin_drop),
              label: Text(
                iSubmitted
                    ? 'Guess Locked'
                    : (_pin == null
                          ? 'Tap Map to Place Pin'
                          : 'Lock GeoGuessr Pin'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Results view for `siteResults` and `completed` stages.
class ExpeditionResultsStageView extends StatelessWidget {
  final ExpeditionState gameState;
  final List<ExpeditionGeoGuess> geoResults;
  final List<ExpeditionMemberInfo> members;
  final List<ExpeditionDestinationInfo> destinations;

  const ExpeditionResultsStageView({
    super.key,
    required this.gameState,
    required this.geoResults,
    required this.members,
    required this.destinations,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = gameState.stage == ExpeditionStage.completed;
    final teamScore = members.fold<int>(0, (sum, m) => sum + m.score);
    Map<String, dynamic> meta = {};
    try {
      if (gameState.stageDataJson != null) {
        meta = Map<String, dynamic>.from(
          jsonDecode(gameState.stageDataJson!) as Map,
        );
      }
    } catch (_) {}
    final siteName = meta['siteName']?.toString();
    final country = meta['country']?.toString();
    final category = meta['unescoCategory']?.toString();
    final siteDesc = meta['siteDescription']?.toString();

    return GoldCard(
      highlight: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCompleted ? Icons.emoji_events : Icons.flag,
                color: AnveshanTheme.goldBright,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isCompleted ? 'Expedition Completed!' : 'Site Results',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              StatusBadge(
                label: 'TEAM: $teamScore PTS',
                color: AnveshanTheme.goldBright,
              ),
            ],
          ),
          if (siteName != null && !isCompleted) ...[
            const SizedBox(height: 8),
            Text(
              '$siteName${country != null ? ' • $country' : ''}${category != null ? ' ($category)' : ''}',
              style: const TextStyle(
                color: AnveshanTheme.goldBright,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (siteDesc != null && siteDesc.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                siteDesc,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
          const SizedBox(height: 10),
          if (geoResults.isNotEmpty) ...[
            const Text(
              'GEOGUESSR ACCURACY',
              style: TextStyle(
                color: AnveshanTheme.gold,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 6),
            ...geoResults.map(
              (g) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  children: [
                    StatusBadge(
                      label: g.isCorrect ? 'CORRECT' : 'WRONG',
                      color: g.isCorrect
                          ? AnveshanTheme.success
                          : AnveshanTheme.danger,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '@${g.username}: ${g.distanceKm.toStringAsFixed(2)} km • +${g.pointsAwarded} pts',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (isCompleted) ...[
            const SizedBox(height: 10),
            Text(
              'Destinations Explored: ${destinations.where((d) => d.isSelected).map((d) => d.siteName).join(', ')}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
