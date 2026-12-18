import 'dart:async';
import 'dart:convert';

import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../services/anveshan_service.dart';
import '../theme/anveshan_theme.dart';
import '../widgets/anveshan_transitions.dart';
import '../widgets/anveshan_widgets.dart';

/// Challenges tab: browse and submit quiz, riddle, photo, and GPS missions,
/// plus quick launch into Heritage GeoGuessr.
class ChallengesScreen extends StatefulWidget {
  final AnveshanService service;
  final HeritageSite? initialSite;
  final VoidCallback? onOpenGeoGuessr;

  const ChallengesScreen({
    super.key,
    required this.service,
    this.initialSite,
    this.onOpenGeoGuessr,
  });

  @override
  State<ChallengesScreen> createState() => _ChallengesScreenState();
}

class _ChallengesScreenState extends State<ChallengesScreen> {
  final _searchController = TextEditingController();
  List<String> _countries = ['All'];
  String _selectedCountry = 'All';
  String _selectedCategory = 'All';
  int? _selectedDifficulty;
  bool? _completedOnly;
  int _totalMatchingSites = 0;

  List<HeritageSite> _sites = [];
  int? _selectedSiteId;
  HeritageSite? _activeSite;
  List<Challenge> _challenges = [];
  Set<int> _completedIds = {};
  bool _loadingSites = true;
  bool _loading = false;
  String? _sitesError;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadCountries();
    _loadSites(preferredSite: widget.initialSite);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCountries() async {
    try {
      final list = await widget.service.listCountries();
      if (!mounted) return;
      setState(() {
        _countries = ['All', ...list];
      });
    } catch (_) {}
  }

  @override
  void didUpdateWidget(covariant ChallengesScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final nextSite = widget.initialSite;
    if (nextSite != null &&
        nextSite.id != null &&
        nextSite.id != oldWidget.initialSite?.id) {
      setState(() {
        _selectedSiteId = nextSite.id;
        _activeSite = nextSite;
        if (!_sites.any((s) => s.id == nextSite.id)) {
          _sites = [nextSite, ..._sites];
        }
      });
      _loadChallenges(nextSite.id!);
    }
  }

  Future<void> _loadSites({HeritageSite? preferredSite}) async {
    setState(() {
      _loadingSites = true;
      _sitesError = null;
    });
    try {
      List<HeritageSite> sites;
      var totalCount = 0;
      try {
        final res = await widget.service.getSitesForChallenges(
          country: _selectedCountry == 'All' ? null : _selectedCountry,
          category: _selectedCategory == 'All' ? null : _selectedCategory,
          searchQuery: _searchController.text.trim().isEmpty
              ? null
              : _searchController.text.trim(),
          limit: 100,
          offset: 0,
        );
        sites = res.sites;
        totalCount = res.totalCount;
      } catch (_) {
        sites = await widget.service.listActiveSites();
        totalCount = sites.length;
      }
      if (!mounted) return;
      setState(() {
        _sites = sites;
        _totalMatchingSites = totalCount;
        _loadingSites = false;
        if (preferredSite?.id != null) {
          _selectedSiteId = preferredSite!.id;
          _activeSite = preferredSite;
          if (!_sites.any((s) => s.id == preferredSite.id)) {
            _sites = [preferredSite, ..._sites];
          }
        } else if (_sites.isNotEmpty) {
          if (_selectedSiteId == null ||
              !_sites.any((s) => s.id == _selectedSiteId)) {
            _selectedSiteId = _sites.first.id;
          }
          _activeSite = _sites.firstWhere(
            (s) => s.id == _selectedSiteId,
            orElse: () => _sites.first,
          );
        } else {
          _selectedSiteId = null;
          _activeSite = null;
          _challenges = [];
        }
      });
      if (_selectedSiteId != null) {
        await _loadChallenges(_selectedSiteId!);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sitesError = '$e';
        _loadingSites = false;
      });
    }
  }

  Future<void> _loadChallenges(int siteId) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final site = await widget.service.getSiteDetails(siteId);
      final challenges = (_selectedDifficulty == null && _completedOnly == null)
          ? await widget.service.getChallengesForSite(siteId)
          : await widget.service.getChallengesForSiteFiltered(
              siteId,
              difficulty: _selectedDifficulty,
              completedOnly: _completedOnly,
            );
      var completed = <int>{};
      try {
        completed = (await widget.service.getCompletedChallengeIds(
          siteId: siteId,
        )).toSet();
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _activeSite = site;
        _challenges = challenges;
        _completedIds = completed;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _openChallengeSequence(int startIndex) async {
    if (_challenges.isEmpty) return;
    await Navigator.of(context).push(
      AnveshanPageRoute<void>(
        builder: (_) => ChallengeDetailScreen(
          service: widget.service,
          challenge: _challenges[startIndex],
          challenges: _challenges,
          initialIndex: startIndex,
          completedIds: _completedIds,
        ),
      ),
    );
    if (mounted && _selectedSiteId != null) {
      await _loadChallenges(_selectedSiteId!);
    }
  }

  int _firstUnansweredIndex() {
    final idx = _challenges.indexWhere(
      (c) => c.id != null && !_completedIds.contains(c.id),
    );
    return idx >= 0 ? idx : 0;
  }

  IconData _iconForType(ChallengeType type) => switch (type) {
    ChallengeType.quiz => Icons.quiz_outlined,
    ChallengeType.riddle => Icons.psychology_outlined,
    ChallengeType.photo => Icons.photo_camera_outlined,
    ChallengeType.gps => Icons.pin_drop_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top + 12;
    return ListView(
      padding: EdgeInsets.fromLTRB(16, topPad, 16, 24),
      children: [
        const SectionHeader(
          subtitle: 'Missions & Trials',
          title: 'Challenges',
        ),
        if (widget.onOpenGeoGuessr != null) ...[
          const SizedBox(height: 12),
          AnveshanCard(
            highlight: true,
            onTap: widget.onOpenGeoGuessr,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AnveshanTheme.primaryBlue.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AnveshanTheme.primaryBlue.withValues(alpha: 0.5),
                    ),
                  ),
                  child: const Icon(
                    Icons.streetview_rounded,
                    color: AnveshanTheme.secondaryBlue,
                    size: 26,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Heritage GeoGuessr',
                        style: TextStyle(
                          color: AnveshanTheme.textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Identify monuments & pin locations within 1 km',
                        style: TextStyle(
                          color: AnveshanTheme.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const StatusBadge(
                  label: 'PLAY',
                  color: AnveshanTheme.primaryBlue,
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        GoldCard(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        labelText: 'Search global heritage sites',
                        hintText: 'Name, city, or country',
                        isDense: true,
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.search),
                          onPressed: () => _loadSites(),
                        ),
                      ),
                      onSubmitted: (_) => _loadSites(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _countries.contains(_selectedCountry)
                          ? _selectedCountry
                          : 'All',
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Country',
                        isDense: true,
                      ),
                      items: _countries
                          .map(
                            (c) => DropdownMenuItem<String>(
                              value: c,
                              child: Text(c, overflow: TextOverflow.ellipsis),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setState(() => _selectedCountry = val);
                        _loadSites();
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _selectedCategory,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        isDense: true,
                      ),
                      items: const ['All', 'Cultural', 'Natural', 'Mixed']
                          .map(
                            (c) => DropdownMenuItem<String>(
                              value: c,
                              child: Text(c),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val == null) return;
                        setState(() => _selectedCategory = val);
                        _loadSites();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int?>(
                      initialValue: _selectedDifficulty,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Difficulty',
                        isDense: true,
                      ),
                      items: const [
                        DropdownMenuItem<int?>(value: null, child: Text('All')),
                        DropdownMenuItem<int?>(
                          value: 1,
                          child: Text('Easy (1)'),
                        ),
                        DropdownMenuItem<int?>(
                          value: 2,
                          child: Text('Medium (2)'),
                        ),
                        DropdownMenuItem<int?>(
                          value: 3,
                          child: Text('Hard (3)'),
                        ),
                      ],
                      onChanged: (val) {
                        setState(() => _selectedDifficulty = val);
                        if (_selectedSiteId != null) {
                          _loadChallenges(_selectedSiteId!);
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<bool?>(
                      initialValue: _completedOnly,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Status',
                        isDense: true,
                      ),
                      items: const [
                        DropdownMenuItem<bool?>(
                          value: null,
                          child: Text('All'),
                        ),
                        DropdownMenuItem<bool?>(
                          value: false,
                          child: Text('Uncompleted'),
                        ),
                        DropdownMenuItem<bool?>(
                          value: true,
                          child: Text('Completed'),
                        ),
                      ],
                      onChanged: (val) {
                        setState(() => _completedOnly = val);
                        if (_selectedSiteId != null) {
                          _loadChallenges(_selectedSiteId!);
                        }
                      },
                    ),
                  ),
                ],
              ),
              if (_totalMatchingSites > 0) ...[
                const SizedBox(height: 6),
                Text(
                  'Showing ${_sites.length} of $_totalMatchingSites global sites',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
              const SizedBox(height: 10),
              _loadingSites
                  ? const LinearProgressIndicator(color: AnveshanTheme.gold)
                  : _sitesError != null
                  ? Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Could not load sites: $_sitesError',
                            style: const TextStyle(color: AnveshanTheme.danger),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _loadSites(),
                          child: const Text('Retry'),
                        ),
                      ],
                    )
                  : _sites.isEmpty
                  ? Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'No active heritage sites available.',
                            style: TextStyle(color: AnveshanTheme.muted),
                          ),
                        ),
                        TextButton(
                          onPressed: () => _loadSites(),
                          child: const Text('Refresh'),
                        ),
                      ],
                    )
                  : DropdownButtonFormField<int>(
                      key: ValueKey('site_dd_$_selectedSiteId'),
                      initialValue: _sites.any((s) => s.id == _selectedSiteId)
                          ? _selectedSiteId
                          : _sites.first.id,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Filter by Heritage Site',
                      ),
                      items: _sites
                          .where((s) => s.id != null)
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
                      onChanged: _loading
                          ? null
                          : (siteId) {
                              if (siteId == null) return;
                              setState(() => _selectedSiteId = siteId);
                              _loadChallenges(siteId);
                            },
                    ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (_loading)
          const AnveshanLoadingView(message: 'Loading site challenges...')
        else if (_error != null)
          AnveshanErrorView(
            message: _error!,
            onRetry: _selectedSiteId == null
                ? () => _loadSites()
                : () => _loadChallenges(_selectedSiteId!),
          )
        else if (_selectedSiteId == null)
          const AnveshanEmptyView(
            icon: Icons.account_balance_outlined,
            title: 'No site selected',
            message:
                'Select an active heritage site above to view its challenges.',
          )
        else if (_challenges.isEmpty)
          AnveshanEmptyView(
            icon: Icons.flag_outlined,
            title: 'No challenges for ${_activeSite?.name ?? 'this site'}',
            message:
                'No active challenges are published for this heritage site yet.',
            actionLabel: 'Refresh',
            onAction: () => _loadChallenges(_selectedSiteId!),
          )
        else ...[
          GoldCard(
            highlight: true,
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${_activeSite?.name ?? 'Site'} Quiz & Missions',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_challenges.where((c) => c.id != null && _completedIds.contains(c.id)).length}/${_challenges.length} completed',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () =>
                      _openChallengeSequence(_firstUnansweredIndex()),
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    _challenges.every(
                          (c) => c.id != null && _completedIds.contains(c.id),
                        )
                        ? 'Review'
                        : 'Start',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ..._challenges.asMap().entries.map(
            (entry) {
              final index = entry.key;
              final challenge = entry.value;
              final isDone =
                  challenge.id != null && _completedIds.contains(challenge.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GoldCard(
                  onTap: () => _openChallengeSequence(index),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AnveshanTheme.surfaceElevated,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _iconForType(challenge.type),
                          color: AnveshanTheme.gold,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              challenge.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              challenge.prompt,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            const SizedBox(height: 6),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                StatusBadge(
                                  label: challenge.type.name.toUpperCase(),
                                  color: AnveshanTheme.info,
                                ),
                                StatusBadge(
                                  label: '${challenge.xpReward} XP',
                                  color: AnveshanTheme.goldBright,
                                  icon: Icons.bolt,
                                ),
                                StatusBadge(
                                  label: 'LVL ${challenge.difficulty}',
                                  color: AnveshanTheme.muted,
                                ),
                                if (isDone)
                                  const StatusBadge(
                                    label: 'COMPLETED',
                                    color: AnveshanTheme.success,
                                    icon: Icons.check_circle,
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: AnveshanTheme.muted,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}

/// Detail screen for submitting quiz, riddle, photo, or GPS challenge attempts
/// with sequential question progression and completion summary.
class ChallengeDetailScreen extends StatefulWidget {
  final AnveshanService service;
  final Challenge challenge;
  final List<Challenge>? challenges;
  final int initialIndex;
  final Set<int> completedIds;
  final Duration autoAdvanceDelay;

  const ChallengeDetailScreen({
    super.key,
    required this.service,
    required this.challenge,
    this.challenges,
    this.initialIndex = 0,
    this.completedIds = const {},
    this.autoAdvanceDelay = const Duration(milliseconds: 1400),
  });

  @override
  State<ChallengeDetailScreen> createState() => _ChallengeDetailScreenState();
}

class _ChallengeDetailScreenState extends State<ChallengeDetailScreen> {
  final _answerController = TextEditingController();
  final _photoPathController = TextEditingController();
  final _latController = TextEditingController();
  final _lonController = TextEditingController();
  final _expeditionIdController = TextEditingController();

  late List<Challenge> _queue;
  late int _currentIndex;
  late Set<int> _completedIds;
  Timer? _advanceTimer;

  bool _submitting = false;
  bool _completedAll = false;
  int _answeredCount = 0;
  int _correctCount = 0;
  int _sessionXp = 0;
  ChallengeSubmission? _lastSubmission;
  String? _error;

  Challenge get _currentChallenge => _queue[_currentIndex];

  @override
  void initState() {
    super.initState();
    _queue = (widget.challenges != null && widget.challenges!.isNotEmpty)
        ? widget.challenges!
        : [widget.challenge];
    _currentIndex = widget.initialIndex.clamp(0, _queue.length - 1);
    _completedIds = {...widget.completedIds};
    _syncControllersForCurrent();
  }

  void _syncControllersForCurrent() {
    _answerController.clear();
    _photoPathController.clear();
    _latController.text = _currentChallenge.targetLatitude != null
        ? '${_currentChallenge.targetLatitude}'
        : '';
    _lonController.text = _currentChallenge.targetLongitude != null
        ? '${_currentChallenge.targetLongitude}'
        : '';
  }

  @override
  void dispose() {
    _advanceTimer?.cancel();
    _answerController.dispose();
    _photoPathController.dispose();
    _latController.dispose();
    _lonController.dispose();
    _expeditionIdController.dispose();
    super.dispose();
  }

  List<String> _parseQuizOptions() {
    final raw = _currentChallenge.optionsJson;
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _submit() async {
    if (_submitting || _lastSubmission != null) return;
    _advanceTimer?.cancel();
    setState(() {
      _submitting = true;
      _error = null;
    });
    final expeditionId = int.tryParse(_expeditionIdController.text.trim());
    final challenge = _currentChallenge;

    try {
      late final ChallengeSubmission result;
      switch (challenge.type) {
        case ChallengeType.quiz:
        case ChallengeType.riddle:
          result = await widget.service.submitAnswer(
            challengeId: challenge.id!,
            answerText: _answerController.text,
            expeditionId: expeditionId,
          );
        case ChallengeType.photo:
          result = await widget.service.submitPhoto(
            challengeId: challenge.id!,
            photoStoragePath: _photoPathController.text,
            latitude: double.tryParse(_latController.text.trim()),
            longitude: double.tryParse(_lonController.text.trim()),
            expeditionId: expeditionId,
          );
        case ChallengeType.gps:
          final lat = double.tryParse(_latController.text.trim());
          final lon = double.tryParse(_lonController.text.trim());
          if (lat == null || lon == null) {
            throw ArgumentError('Valid latitude and longitude are required.');
          }
          result = await widget.service.submitGps(
            challengeId: challenge.id!,
            latitude: lat,
            longitude: lon,
            expeditionId: expeditionId,
          );
      }
      if (!mounted) return;
      setState(() {
        _lastSubmission = result;
        _submitting = false;
        _answeredCount++;
        if (result.verificationStatus == SubmissionStatus.approved) {
          _correctCount++;
          if (challenge.id != null) {
            _completedIds.add(challenge.id!);
          }
        }
        _sessionXp += result.xpAwarded;
      });
      _advanceTimer = Timer(widget.autoAdvanceDelay, _advanceToNext);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _submitting = false;
      });
    }
  }

  void _advanceToNext() {
    _advanceTimer?.cancel();
    if (!mounted) return;
    if (_currentIndex + 1 < _queue.length) {
      setState(() {
        _currentIndex++;
        _lastSubmission = null;
        _error = null;
        _syncControllersForCurrent();
      });
    } else {
      setState(() {
        _completedAll = true;
        _lastSubmission = null;
        _error = null;
      });
    }
  }

  void _restartReview() {
    _advanceTimer?.cancel();
    setState(() {
      _currentIndex = 0;
      _completedAll = false;
      _answeredCount = 0;
      _correctCount = 0;
      _sessionXp = 0;
      _lastSubmission = null;
      _error = null;
      _syncControllersForCurrent();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_completedAll) {
      return Scaffold(
        appBar: AppBar(title: const Text('Challenges Complete')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: GoldCard(
              highlight: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.emoji_events,
                    color: AnveshanTheme.goldBright,
                    size: 52,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'All Questions Answered!',
                    style: Theme.of(context).textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Answered: $_answeredCount • Approved: $_correctCount • Earned: +$_sessionXp XP',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _restartReview,
                      icon: const Icon(Icons.replay),
                      label: const Text('Review / Retry (No Extra XP)'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Back to Challenges'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final challenge = _currentChallenge;
    final options = _parseQuizOptions();
    final isAlreadyCompleted =
        challenge.id != null && _completedIds.contains(challenge.id);
    final progressValue =
        (_currentIndex + (_lastSubmission != null ? 1 : 0)) / _queue.length;

    return Scaffold(
      appBar: AppBar(title: Text(challenge.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_queue.length}',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: AnveshanTheme.goldBright,
                ),
              ),
              const Spacer(),
              if (isAlreadyCompleted)
                const StatusBadge(
                  label: 'COMPLETED',
                  color: AnveshanTheme.success,
                  icon: Icons.check_circle,
                ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progressValue.clamp(0.0, 1.0),
              minHeight: 6,
              color: AnveshanTheme.gold,
              backgroundColor: AnveshanTheme.surfaceElevated,
            ),
          ),
          const SizedBox(height: 14),
          AnimatedSwitcher(
            duration: AnveshanMotion.resolve(context, AnveshanMotion.content),
            switchInCurve: AnveshanMotion.easeOut,
            switchOutCurve: Curves.easeIn,
            child: GoldCard(
              key: ValueKey('q_${challenge.id ?? _currentIndex}'),
              highlight: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      StatusBadge(
                        label: challenge.type.name.toUpperCase(),
                        color: AnveshanTheme.info,
                      ),
                      if (challenge.challengeSubtype != null &&
                          challenge.challengeSubtype!.isNotEmpty)
                        StatusBadge(
                          label: challenge.challengeSubtype!
                              .replaceAll('_', ' ')
                              .toUpperCase(),
                          color: AnveshanTheme.secondaryBlue,
                        ),
                      StatusBadge(
                        label: '${challenge.xpReward} XP',
                        color: AnveshanTheme.goldBright,
                        icon: Icons.bolt,
                      ),
                    ],
                  ),
                  if (challenge.referenceImageUrl != null &&
                      challenge.referenceImageUrl!.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        challenge.referenceImageUrl!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          height: 90,
                          color: AnveshanTheme.surfaceElevated,
                          alignment: Alignment.center,
                          child: const Text(
                            'Verified image unavailable offline',
                          ),
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Text(challenge.prompt),
                  if (challenge.hint != null && challenge.hint!.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Hint: ${challenge.hint}',
                      style: const TextStyle(
                        color: AnveshanTheme.gold,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          GoldCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (challenge.type == ChallengeType.quiz ||
                    challenge.type == ChallengeType.riddle) ...[
                  if (options.isNotEmpty) ...[
                    Text(
                      'Select an option:',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: options
                          .map(
                            (opt) => ChoiceChip(
                              label: Text(opt),
                              selected: _answerController.text == opt,
                              onSelected: (_) => setState(
                                () => _answerController.text = opt,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                  ],
                  TextField(
                    controller: _answerController,
                    decoration: const InputDecoration(
                      labelText: 'Your Answer',
                    ),
                  ),
                ] else if (challenge.type == ChallengeType.photo) ...[
                  TextField(
                    controller: _photoPathController,
                    decoration: const InputDecoration(
                      labelText: 'Photo Storage Reference Path',
                      hintText: 'e.g. submissions/user/photo_01.jpg',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Direct camera upload requires adding image_picker / cloud upload flow. Backend verifies storage references only.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ] else if (challenge.type == ChallengeType.gps) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _latController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Latitude',
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _lonController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                            signed: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Longitude',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                TextField(
                  controller: _expeditionIdController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Expedition ID (optional)',
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: (_submitting || _lastSubmission != null)
                        ? null
                        : _submit,
                    icon: const Icon(Icons.send),
                    label: Text(
                      _submitting ? 'Submitting...' : 'Submit Attempt',
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 14),
            AnveshanErrorView(message: _error!),
          ],
          AnimatedSwitcher(
            duration: AnveshanMotion.resolve(context, AnveshanMotion.content),
            switchInCurve: AnveshanMotion.easeOut,
            child: _lastSubmission == null
                ? const SizedBox.shrink()
                : Padding(
                    key: ValueKey(
                      'sub_${_lastSubmission!.id ?? _answeredCount}',
                    ),
                    padding: const EdgeInsets.only(top: 14),
                    child: GoldCard(
                      highlight: true,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              StatusBadge(
                                label: _lastSubmission!.verificationStatus.name
                                    .toUpperCase(),
                                color: switch (_lastSubmission!
                                    .verificationStatus) {
                                  SubmissionStatus.approved =>
                                    AnveshanTheme.success,
                                  SubmissionStatus.rejected =>
                                    AnveshanTheme.danger,
                                  SubmissionStatus.pending =>
                                    AnveshanTheme.gold,
                                },
                              ),
                              const Spacer(),
                              AnveshanAnimatedCounter(
                                value: _lastSubmission!.xpAwarded,
                                prefix: '+',
                                suffix: ' XP',
                                style: const TextStyle(
                                  color: AnveshanTheme.goldBright,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                          if (_lastSubmission!.verificationNotes != null) ...[
                            const SizedBox(height: 8),
                            Text(_lastSubmission!.verificationNotes!),
                          ],
                          if (_lastSubmission!.correctAnswer != null &&
                              _lastSubmission!.correctAnswer!.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Text(
                              'Correct Answer: ${_lastSubmission!.correctAnswer}',
                              style: const TextStyle(
                                color: AnveshanTheme.goldBright,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                          if (_lastSubmission!.explanation != null &&
                              _lastSubmission!.explanation!.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AnveshanTheme.surfaceElevated,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _lastSubmission!.explanation!,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                                  if (_lastSubmission!.sourceAttribution !=
                                          null &&
                                      _lastSubmission!
                                          .sourceAttribution!
                                          .isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      'Source: ${_lastSubmission!.sourceAttribution!}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: AnveshanTheme.muted,
                                          ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton.icon(
                              onPressed: _advanceToNext,
                              icon: const Icon(Icons.arrow_forward),
                              label: Text(
                                _currentIndex + 1 < _queue.length
                                    ? 'Next Question'
                                    : 'Finish',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
