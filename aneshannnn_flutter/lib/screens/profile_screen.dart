import 'dart:convert';

import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../services/anveshan_service.dart';
import '../theme/anveshan_theme.dart';
import '../widgets/anveshan_transitions.dart';
import '../widgets/anveshan_widgets.dart';

class _AchievementItem {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int xpReward;
  final String? unlockedAt;

  const _AchievementItem({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.xpReward,
    this.unlockedAt,
  });
}

/// Profile & progression tab showing player XP, animated level progress,
/// selectable titles, achievements, expedition history, and leaderboards.
class ProfileScreen extends StatefulWidget {
  final AnveshanService service;
  final Future<void> Function() onSignOut;

  const ProfileScreen({
    super.key,
    required this.service,
    required this.onSignOut,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _loading = true;
  bool _loadingInFlight = false;
  String? _error;
  UserProfile? _profile;
  PlayerStats? _stats;
  List<_AchievementItem> _achievements = const [];
  List<String> _unlockedTitles = const ['Novice Explorer'];
  Map<String, String> _siteTitles = const {};
  List<ExpeditionHistoryEntry> _history = const [];

  int? _previousLevel;
  int? _previousAchievementCount;
  String? _celebrationBanner;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_loadingInFlight) return;
    _loadingInFlight = true;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await widget.service.ensureMyProfile();
      final stats = await widget.service.getMyStats();
      var history = const <ExpeditionHistoryEntry>[];
      try {
        history = await widget.service.getExpeditionHistory(limit: 10);
      } catch (_) {}

      final parsedAchievements = _parseAchievements(stats.achievementsJson);
      final parsedTitles = _parseTitles(stats.unlockedTitlesJson);
      final parsedSiteTitles = _parseSiteTitles(stats.siteTitlesJson);

      String? banner;
      if (_previousLevel != null && stats.level > _previousLevel!) {
        banner = 'Level Up! You reached Level ${stats.level}.';
      } else if (_previousAchievementCount != null &&
          parsedAchievements.length > _previousAchievementCount!) {
        banner = 'New Achievement Unlocked: ${parsedAchievements.last.name}!';
      }
      _previousLevel = stats.level;
      _previousAchievementCount = parsedAchievements.length;

      if (!mounted) return;
      setState(() {
        _profile = profile;
        _stats = stats;
        _achievements = parsedAchievements;
        _unlockedTitles = parsedTitles;
        _siteTitles = parsedSiteTitles;
        _history = history;
        if (banner != null) _celebrationBanner = banner;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    } finally {
      _loadingInFlight = false;
    }
  }

  Future<void> _editProfile() async {
    final profile = _profile;
    if (profile == null) return;
    final nameCtrl = TextEditingController(text: profile.displayName);
    final bioCtrl = TextEditingController(text: profile.bio ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Display Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bioCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Bio'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true) {
      try {
        await widget.service.updateProfile(
          displayName: nameCtrl.text,
          bio: bioCtrl.text,
        );
        await _load();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update profile: $e')),
        );
      }
    }
    nameCtrl.dispose();
    bioCtrl.dispose();
  }

  Future<void> _openTitlePicker() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AnveshanTheme.surface,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select Explorer Title',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              ..._unlockedTitles.map(
                (t) => ListTile(
                  leading: Icon(
                    (_stats?.selectedTitle ?? _stats?.rankTitle) == t
                        ? Icons.check_circle
                        : Icons.military_tech_outlined,
                    color: AnveshanTheme.goldBright,
                  ),
                  title: Text(t),
                  onTap: () => Navigator.of(ctx).pop(t),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (selected != null) {
      try {
        await widget.service.selectTitle(selected);
        await _load();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not select title: $e')),
        );
      }
    }
  }

  void _openLeaderboards() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AnveshanTheme.surface,
      builder: (_) => _LeaderboardSheet(service: widget.service),
    );
  }

  List<_AchievementItem> _parseAchievements(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded.map((e) {
          if (e is Map) {
            return _AchievementItem(
              id: e['id']?.toString() ?? '',
              name: e['name']?.toString() ?? 'Achievement',
              description: e['description']?.toString() ?? '',
              icon: e['icon']?.toString() ?? 'emoji_events',
              xpReward: (e['xpReward'] as num?)?.toInt() ?? 0,
              unlockedAt: e['unlockedAt']?.toString(),
            );
          }
          final s = e.toString();
          return _AchievementItem(
            id: s,
            name: s,
            description: '',
            icon: 'emoji_events',
            xpReward: 0,
          );
        }).toList();
      }
    } catch (_) {}
    return [];
  }

  List<String> _parseTitles(String? raw) {
    if (raw == null || raw.isEmpty) return ['Novice Explorer'];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List && decoded.isNotEmpty) {
        return decoded.map((e) => e.toString()).toList();
      }
    } catch (_) {}
    return ['Novice Explorer'];
  }

  Map<String, String> _parseSiteTitles(String raw) {
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map) {
        return decoded.map((k, v) => MapEntry(k.toString(), v.toString()));
      }
    } catch (_) {}
    return {};
  }

  IconData _iconForAchievement(String icon) => switch (icon) {
    'explore' => Icons.explore_outlined,
    'quiz' => Icons.quiz_outlined,
    'menu_book' => Icons.menu_book_outlined,
    'pin_drop' => Icons.pin_drop_outlined,
    'military_tech' => Icons.military_tech_outlined,
    'public' => Icons.public_outlined,
    _ => Icons.emoji_events_outlined,
  };

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.paddingOf(context).top + 16,
          16,
          24,
        ),
        children: const [
          AnveshanSkeletonCard(height: 112),
          SizedBox(height: 12),
          AnveshanSkeletonCard(height: 84),
          SizedBox(height: 12),
          AnveshanSkeletonCard(height: 140),
        ],
      );
    }
    if (_error != null) {
      return AnveshanErrorView(message: _error!, onRetry: _load);
    }
    if (_profile == null || _stats == null) {
      return AnveshanEmptyView(
        icon: Icons.person_outline_rounded,
        title: 'Profile unavailable',
        message: 'Sign in again or retry to initialize your explorer profile.',
        actionLabel: 'Retry',
        onAction: _load,
      );
    }

    final profile = _profile!;
    final stats = _stats!;
    final xpInLevel = stats.totalXp % 250;
    final activeTitle = stats.selectedTitle ?? stats.rankTitle;

    return RefreshIndicator(
      color: AnveshanTheme.gold,
      onRefresh: _load,
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.paddingOf(context).top + 12,
          16,
          24,
        ),
        children: [
          SectionHeader(
            subtitle: 'Explorer Dossier',
            title: 'Profile & Rank',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: _editProfile,
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: AnveshanTheme.primaryBlue,
                  ),
                  tooltip: 'Edit profile',
                ),
                IconButton(
                  onPressed: widget.onSignOut,
                  icon: const Icon(
                    Icons.logout_rounded,
                    color: AnveshanTheme.textSecondary,
                  ),
                  tooltip: 'Sign out',
                ),
              ],
            ),
          ),
          if (_celebrationBanner != null) ...[
            const SizedBox(height: 10),
            GoldCard(
              highlight: true,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.auto_awesome,
                    color: AnveshanTheme.goldBright,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _celebrationBanner!,
                      style: const TextStyle(
                        color: AnveshanTheme.goldBright,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    onPressed: () => setState(() => _celebrationBanner = null),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 12),
          GoldCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: AnveshanTheme.surfaceElevated,
                      foregroundColor: AnveshanTheme.goldBright,
                      child: Text(
                        profile.displayName.isNotEmpty
                            ? profile.displayName[0].toUpperCase()
                            : '?',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            profile.displayName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          Text(
                            '@${profile.username}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: _openTitlePicker,
                            child: StatusBadge(
                              label: activeTitle.toUpperCase(),
                              color: AnveshanTheme.goldBright,
                              icon: Icons.military_tech,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (profile.bio != null && profile.bio!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(profile.bio!),
                ],
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Level ${stats.level}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AnveshanTheme.goldBright,
                      ),
                    ),
                    Text(
                      '${stats.totalXp} XP ($xpInLevel / 250 to next)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: xpInLevel / 250.0),
                  duration: const Duration(milliseconds: 500),
                  builder: (_, value, _) => ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: value,
                      minHeight: 8,
                      backgroundColor: AnveshanTheme.surfaceElevated,
                      color: AnveshanTheme.gold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatTile(
                  label: 'Challenges',
                  value: '${stats.challengesCompletedCount}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatTile(
                  label: 'Expeditions',
                  value: '${stats.expeditionsCompletedCount}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatTile(
                  label: 'Sites',
                  value: '${stats.sitesDiscoveredCount}',
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          GoldCard(
            onTap: _openLeaderboards,
            highlight: true,
            child: Row(
              children: [
                const Icon(
                  Icons.leaderboard_outlined,
                  color: AnveshanTheme.goldBright,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Leaderboards',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'View Global, Weekly, and Party Explorer rankings.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AnveshanTheme.muted),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GoldCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Achievements (${_achievements.length})',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: _openTitlePicker,
                      child: Text('Titles (${_unlockedTitles.length})'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (_achievements.isEmpty)
                  Text(
                    'Complete heritage challenges and expeditions to unlock achievements.',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else
                  ..._achievements.map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            _iconForAchievement(a.icon),
                            color: AnveshanTheme.goldBright,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  a.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (a.description.isNotEmpty)
                                  Text(
                                    a.description,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                  ),
                              ],
                            ),
                          ),
                          if (a.xpReward > 0)
                            StatusBadge(
                              label: '+${a.xpReward} XP',
                              color: AnveshanTheme.gold,
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GoldCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Expedition History (${_history.length})',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                if (_history.isEmpty)
                  Text(
                    'No completed multiplayer expeditions yet.',
                    style: Theme.of(context).textTheme.bodySmall,
                  )
                else
                  ..._history.map(
                    (h) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  h.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              StatusBadge(
                                label: '#${h.myRank} / ${h.totalMembers}',
                                color: AnveshanTheme.goldBright,
                              ),
                            ],
                          ),
                          Text(
                            '${h.sitesVisitedCount} site(s) • ${h.myScore} pts • '
                            'GeoGuessr ${h.geoCorrectCount}/${h.geoGuessesCount}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (_siteTitles.isNotEmpty) ...[
            const SizedBox(height: 12),
            GoldCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Earned Site Titles (${_siteTitles.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ..._siteTitles.entries.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text('Site #${e.key}: ${e.value}'),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: widget.onSignOut,
            icon: const Icon(Icons.logout),
            label: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}

class _LeaderboardSheet extends StatefulWidget {
  final AnveshanService service;
  const _LeaderboardSheet({required this.service});

  @override
  State<_LeaderboardSheet> createState() => _LeaderboardSheetState();
}

class _LeaderboardSheetState extends State<_LeaderboardSheet> {
  String _scope = 'global';
  bool _loading = true;
  bool _loadingInFlight = false;
  String? _error;
  List<LeaderboardEntry> _entries = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (_loadingInFlight) return;
    _loadingInFlight = true;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final rows = await widget.service.getLeaderboard(scope: _scope);
      if (!mounted) return;
      setState(() {
        _entries = rows;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    } finally {
      _loadingInFlight = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: 460,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Explorer Leaderboards',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'global', label: Text('Global')),
                  ButtonSegment(value: 'weekly', label: Text('Weekly')),
                  ButtonSegment(value: 'party', label: Text('Party')),
                ],
                selected: {_scope},
                onSelectionChanged: (sel) {
                  _scope = sel.first;
                  _load();
                },
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _loading
                    ? const AnveshanLoadingView(message: 'Loading rankings...')
                    : _error != null
                    ? AnveshanErrorView(message: _error!, onRetry: _load)
                    : _entries.isEmpty
                    ? const Center(child: Text('No explorers ranked yet.'))
                    : ListView.builder(
                        itemCount: _entries.length,
                        itemBuilder: (_, i) {
                          final e = _entries[i];
                          return ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AnveshanTheme.surfaceElevated,
                              foregroundColor: AnveshanTheme.goldBright,
                              child: Text('#${e.rank}'),
                            ),
                            title: Text(e.displayName),
                            subtitle: Text(
                              '${e.selectedTitle} • Lvl ${e.level}',
                            ),
                            trailing: Text(
                              '${e.totalXp} XP',
                              style: const TextStyle(
                                color: AnveshanTheme.goldBright,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;

  const _StatTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return GoldCard(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: AnveshanTheme.goldBright,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
