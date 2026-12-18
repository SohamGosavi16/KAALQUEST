import 'dart:async';

import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/anveshan_service.dart';
import '../services/location_service.dart';
import '../theme/anveshan_theme.dart';
import '../widgets/anveshan_transitions.dart';
import '../widgets/anveshan_widgets.dart';
import '../widgets/expedition_gameplay_views.dart';

/// Expeditions tab: create rooms, join via room code, and inspect room state.
class ExpeditionsScreen extends StatefulWidget {
  final AnveshanService service;

  const ExpeditionsScreen({super.key, required this.service});

  @override
  State<ExpeditionsScreen> createState() => _ExpeditionsScreenState();
}

class _ExpeditionsScreenState extends State<ExpeditionsScreen> {
  final _roomCodeController = TextEditingController();
  final _titleController = TextEditingController();

  List<HeritageSite> _sites = [];
  int? _selectedSiteId;
  bool _loadingSites = true;
  String? _sitesError;

  bool _isPublic = false;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSites();
  }

  @override
  void dispose() {
    _roomCodeController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _loadSites() async {
    setState(() {
      _loadingSites = true;
      _sitesError = null;
    });
    try {
      final sites = await widget.service.listActiveSites();
      if (!mounted) return;
      setState(() {
        _sites = sites;
        if (_sites.isNotEmpty &&
            (_selectedSiteId == null ||
                !_sites.any((s) => s.id == _selectedSiteId))) {
          _selectedSiteId = _sites.first.id;
        }
        _loadingSites = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _sitesError = '$e';
        _loadingSites = false;
      });
    }
  }

  Future<void> _join() async {
    final code = _roomCodeController.text.trim().toUpperCase();
    if (code.length != 6) {
      setState(() => _error = 'Room code must be 6 characters.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final details = await widget.service.joinExpedition(code);
      if (!mounted) return;
      setState(() => _busy = false);
      _openRoom(details);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  Future<void> _create() async {
    final siteId = _selectedSiteId;
    final title = _titleController.text.trim();
    if (siteId == null || siteId <= 0) {
      setState(() => _error = 'Please select an active heritage site.');
      return;
    }
    if (title.isEmpty) {
      setState(() => _error = 'Please enter an expedition title.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final details = await widget.service.createExpedition(
        heritageSiteId: siteId,
        title: title,
        isPublic: _isPublic,
      );
      if (!mounted) return;
      setState(() => _busy = false);
      _openRoom(details);
    } on HeritageSiteNotFoundException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _busy = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  void _openRoom(ExpeditionDetails details) {
    Navigator.of(context).push(
      AnveshanPageRoute<void>(
        builder: (_) => ExpeditionRoomScreen(
          service: widget.service,
          initialDetails: details,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.paddingOf(context).top + 12;
    return ListView(
      padding: EdgeInsets.fromLTRB(16, topPad, 16, 24),
      children: [
        const SectionHeader(
          subtitle: 'Multiplayer Parties',
          title: 'Expeditions',
        ),
        const SizedBox(height: 14),
        GoldCard(
          highlight: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Join with Room Code',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _roomCodeController,
                      textCapitalization: TextCapitalization.characters,
                      maxLength: 6,
                      decoration: const InputDecoration(
                        labelText: '6-Char Code',
                        counterText: '',
                        isDense: true,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _busy ? null : _join,
                    child: const Text('Join'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GoldCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create New Expedition',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Expedition Title',
                  hintText: 'e.g. Dawn Walk at Qutub',
                ),
              ),
              const SizedBox(height: 10),
              if (_loadingSites)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: LinearProgressIndicator(color: AnveshanTheme.gold),
                )
              else if (_sitesError != null)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Could not load sites: $_sitesError',
                        style: const TextStyle(color: AnveshanTheme.danger),
                      ),
                    ),
                    TextButton(
                      onPressed: _loadSites,
                      child: const Text('Retry'),
                    ),
                  ],
                )
              else if (_sites.isEmpty)
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'No active heritage sites available.',
                        style: TextStyle(color: AnveshanTheme.muted),
                      ),
                    ),
                    TextButton(
                      onPressed: _loadSites,
                      child: const Text('Refresh'),
                    ),
                  ],
                )
              else
                DropdownButtonFormField<int>(
                  initialValue: _selectedSiteId,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'Heritage Site',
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
                  onChanged: _busy
                      ? null
                      : (v) => setState(() => _selectedSiteId = v),
                ),
              const SizedBox(height: 6),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Public Lobby'),
                value: _isPublic,
                activeThumbColor: AnveshanTheme.gold,
                onChanged: (v) => setState(() => _isPublic = v),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _busy ? null : _create,
                  icon: const Icon(Icons.add),
                  label: const Text('Create Expedition Room'),
                ),
              ),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 14),
          AnveshanErrorView(message: _error!),
        ],
      ],
    );
  }
}

class _LiveLocation {
  final String username;
  final double latitude;
  final double longitude;
  final DateTime updatedAt;

  const _LiveLocation({
    required this.username,
    required this.latitude,
    required this.longitude,
    required this.updatedAt,
  });
}

/// Real-time expedition room connected to Serverpod's `watchExpedition` stream.
class ExpeditionRoomScreen extends StatefulWidget {
  final AnveshanService service;
  final ExpeditionDetails initialDetails;
  final LocationService locationService;

  const ExpeditionRoomScreen({
    super.key,
    required this.service,
    required this.initialDetails,
    this.locationService = const LocationService(),
  });

  @override
  State<ExpeditionRoomScreen> createState() => _ExpeditionRoomScreenState();
}

class _ExpeditionRoomScreenState extends State<ExpeditionRoomScreen>
    with WidgetsBindingObserver {
  late ExpeditionDetails _details;
  int? _myProfileId;
  StreamSubscription<ExpeditionEvent>? _subscription;
  StreamSubscription<LocationFix>? _positionSubscription;
  Timer? _reconnectTimer;
  bool _disposed = false;
  bool _streamConnected = false;
  bool _busy = false;
  String? _error;

  LocationFix? _myPosition;
  LocationAccessStatus? _locationStatus;
  DateTime? _lastLocationSentAt;
  String? _locationMessage;

  final Map<int, bool> _presenceByUserId = {};
  final Map<int, _LiveLocation> _locationsByUserId = {};
  final List<String> _recentEvents = [];

  List<HeritageSite> _allSites = [];
  HeritageDetailBundle? _discoveryBundle;
  bool _loadingStageAssets = false;
  String? _stageAssetError;
  Challenge? _activeChallenge;
  List<ExpeditionGeoGuess> _geoResults = [];
  int? _loadedSiteId;
  int? _loadedChallengeId;
  String? _loadedGeoResultsKey;
  final ValueNotifier<int> _gpsUiTick = ValueNotifier<int>(0);

  bool get _isHost {
    if (_myProfileId == null) return false;
    if (_details.expedition.hostId == _myProfileId) return true;
    return _details.members.any(
      (m) =>
          m.userProfileId == _myProfileId &&
          m.role == ExpeditionMemberRole.host,
    );
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _details = widget.initialDetails;
    _loadMyProfile();
    _loadActiveSites();
    _syncStageAssets();
    _connectStream();
    if (_details.expedition.status == ExpeditionStatus.active) {
      _startLocationTracking();
    }
  }

  Future<void> _loadMyProfile() async {
    try {
      final profile = await widget.service.getMyProfile();
      if (!mounted || _disposed) return;
      setState(() => _myProfileId = profile?.id);
    } catch (_) {}
  }

  Future<void> _loadActiveSites() async {
    try {
      final sites = await widget.service.listActiveSites(limit: 50);
      if (!mounted || _disposed) return;
      setState(() => _allSites = sites);
    } catch (_) {}
  }

  Future<void> _syncStageAssets() async {
    final gs = _details.gameState;
    if (gs == null || gs.stage == ExpeditionStage.lobby) return;
    final siteId = gs.currentHeritageSiteId;
    if (siteId != null &&
        siteId != _loadedSiteId &&
        (gs.stage == ExpeditionStage.heritageIntro ||
            gs.stage == ExpeditionStage.heritageVideo ||
            gs.stage == ExpeditionStage.historicalDiscovery)) {
      _loadedSiteId = siteId;
      setState(() {
        _loadingStageAssets = true;
        _stageAssetError = null;
      });
      try {
        final bundle = await widget.service.getHeritageDetailBundle(siteId);
        if (!mounted || _disposed) return;
        setState(() {
          _discoveryBundle = bundle;
          _loadingStageAssets = false;
        });
      } catch (e) {
        _loadedSiteId = null;
        if (!mounted || _disposed) return;
        setState(() {
          _stageAssetError = '$e';
          _loadingStageAssets = false;
        });
      }
    }

    final challengeId = gs.currentChallengeId;
    if (gs.stage == ExpeditionStage.teamQuiz &&
        challengeId != null &&
        challengeId != _loadedChallengeId) {
      _loadedChallengeId = challengeId;
      try {
        final c = await widget.service.getChallengeDetails(challengeId);
        if (!mounted || _disposed) return;
        setState(() => _activeChallenge = c);
      } catch (e) {
        _loadedChallengeId = null;
        if (!mounted || _disposed) return;
        setState(() => _error = 'Could not load quiz question: $e');
      }
    }

    final geoKey = '${gs.stage.name}:${siteId ?? -1}';
    if ((gs.stage == ExpeditionStage.siteResults ||
            gs.stage == ExpeditionStage.completed) &&
        siteId != null &&
        _loadedGeoResultsKey != geoKey) {
      _loadedGeoResultsKey = geoKey;
      try {
        final results = await widget.service.getExpeditionGeoResults(
          expeditionId: _details.expedition.id!,
          heritageSiteId: siteId,
        );
        if (!mounted || _disposed) return;
        setState(() => _geoResults = results);
      } catch (_) {
        _loadedGeoResultsKey = null;
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      // Stop foreground GPS while app is backgrounded.
      _stopLocationTracking();
    } else if (state == AppLifecycleState.resumed) {
      _refresh();
      if (!_streamConnected &&
          _details.expedition.status != ExpeditionStatus.completed &&
          _details.expedition.status != ExpeditionStatus.cancelled) {
        _connectStream();
      }
      if (_details.expedition.status == ExpeditionStatus.active) {
        _startLocationTracking();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposed = true;
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    _stopLocationTracking();
    _gpsUiTick.dispose();
    super.dispose();
  }

  void _connectStream() {
    if (_disposed) return;
    _subscription?.cancel();
    _reconnectTimer?.cancel();

    final expeditionId = _details.expedition.id!;
    _subscription = widget.service
        .watchExpedition(expeditionId)
        .listen(
          (event) {
            if (!mounted || _disposed) return;
            _handleEvent(event);
          },
          onError: (_) {
            if (!mounted || _disposed) return;
            setState(() => _streamConnected = false);
            _scheduleReconnect();
          },
          onDone: () {
            if (!mounted || _disposed) return;
            setState(() => _streamConnected = false);
            final status = _details.expedition.status;
            if (status != ExpeditionStatus.completed &&
                status != ExpeditionStatus.cancelled) {
              _scheduleReconnect();
            }
          },
        );
    setState(() => _streamConnected = true);
  }

  void _scheduleReconnect() {
    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(const Duration(seconds: 3), () {
      if (!_disposed && mounted) {
        _refresh();
        _connectStream();
      }
    });
  }

  void _handleEvent(ExpeditionEvent event) {
    if (event.type == ExpeditionEventType.locationUpdated &&
        event.leaderboard == null &&
        event.destinations == null &&
        event.gameState == null) {
      if (event.userProfileId != null &&
          event.latitude != null &&
          event.longitude != null) {
        _locationsByUserId[event.userProfileId!] = _LiveLocation(
          username: event.username ?? 'Explorer',
          latitude: event.latitude!,
          longitude: event.longitude!,
          updatedAt: event.timestamp,
        );
        _gpsUiTick.value++;
      }
      if (!_streamConnected) {
        setState(() => _streamConnected = true);
      }
      return;
    }

    setState(() {
      _streamConnected = true;

      if (event.leaderboard != null ||
          event.destinations != null ||
          event.gameState != null) {
        _details = ExpeditionDetails(
          expedition: _details.expedition,
          members: event.leaderboard ?? _details.members,
          destinations: event.destinations ?? _details.destinations,
          gameState: event.gameState ?? _details.gameState,
        );
      }

      switch (event.type) {
        case ExpeditionEventType.memberJoined:
          if (event.userProfileId != null) {
            _presenceByUserId[event.userProfileId!] = true;
          }
          _pushEvent('${event.username ?? 'Explorer'} joined the expedition.');
        case ExpeditionEventType.memberLeft:
          if (event.userProfileId != null) {
            _presenceByUserId.remove(event.userProfileId);
            _locationsByUserId.remove(event.userProfileId);
          }
          final newHost = _details.members
              .where((m) => m.role == ExpeditionMemberRole.host)
              .firstOrNull;
          if (newHost != null &&
              newHost.userProfileId != _details.expedition.hostId) {
            _details = ExpeditionDetails(
              expedition: _details.expedition.copyWith(
                hostId: newHost.userProfileId,
              ),
              members: _details.members,
            );
          }
          _pushEvent('${event.username ?? 'Explorer'} left the expedition.');
        case ExpeditionEventType.presenceChanged:
          if (event.userProfileId != null && event.isPresent != null) {
            _presenceByUserId[event.userProfileId!] = event.isPresent!;
          }
        case ExpeditionEventType.locationUpdated:
          if (event.userProfileId != null &&
              event.latitude != null &&
              event.longitude != null) {
            _locationsByUserId[event.userProfileId!] = _LiveLocation(
              username: event.username ?? 'Explorer',
              latitude: event.latitude!,
              longitude: event.longitude!,
              updatedAt: event.timestamp,
            );
          }
        case ExpeditionEventType.statusChanged:
          if (event.status != null) {
            _details = ExpeditionDetails(
              expedition: _details.expedition.copyWith(status: event.status),
              members: _details.members,
            );
            _pushEvent(
              'Expedition status: ${event.status!.name.toUpperCase()}',
            );
            if (event.status == ExpeditionStatus.active) {
              _startLocationTracking();
            } else if (event.status == ExpeditionStatus.completed ||
                event.status == ExpeditionStatus.cancelled) {
              _stopLocationTracking();
              _locationsByUserId.clear();
            }
          }
        case ExpeditionEventType.challengeCompleted:
          _pushEvent(
            '${event.username ?? 'Explorer'} completed Challenge '
            '#${event.challengeId ?? '?'} (+${event.xpAwarded ?? 0} XP)!',
          );
        case ExpeditionEventType.leaderboardUpdated:
          _pushEvent('Leaderboard updated.');
        case ExpeditionEventType.itineraryUpdated:
          _pushEvent(event.message ?? 'Expedition itinerary updated.');
        case ExpeditionEventType.stageChanged:
          _pushEvent(
            event.message ??
                'Stage: ${event.gameState?.stage.name ?? 'updated'}',
          );
        case ExpeditionEventType.geoGuessSubmitted:
          _pushEvent(event.message ?? 'A player locked their GeoGuessr pin.');
      }
    });
    if (event.type == ExpeditionEventType.stageChanged ||
        event.type == ExpeditionEventType.statusChanged) {
      _syncStageAssets();
    }
  }

  void _pushEvent(String message) {
    _recentEvents.insert(0, message);
    if (_recentEvents.length > 6) {
      _recentEvents.removeLast();
    }
  }

  Future<void> _refresh() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final refreshed = await widget.service.getExpeditionDetails(
        _details.expedition.id!,
      );
      if (!mounted) return;
      setState(() {
        _details = refreshed;
        _busy = false;
      });
      await _syncStageAssets();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  Future<void> _startLocationTracking() async {
    if (_disposed || _positionSubscription != null) return;
    if (_details.expedition.status != ExpeditionStatus.active) return;

    final status = await widget.locationService.ensureForegroundPermission();
    if (!mounted || _disposed) return;

    setState(() {
      _locationStatus = status;
      _locationMessage = switch (status) {
        LocationAccessStatus.granted =>
          'Tracking foreground GPS (5m filter)...',
        LocationAccessStatus.serviceDisabled =>
          'Location services are turned off on this device.',
        LocationAccessStatus.denied =>
          'Location permission denied. Grant permission to share your position.',
        LocationAccessStatus.deniedForever =>
          'Location permission permanently denied. Enable it in app settings.',
        LocationAccessStatus.unsupported =>
          'Automatic GPS is unavailable on this platform (Flutter Web preview or geolocator plugin pending installation).',
      };
    });

    if (status != LocationAccessStatus.granted) return;

    try {
      final initial = await widget.locationService.getCurrentPosition();
      if (!mounted || _disposed) return;
      await _publishPosition(initial);
    } catch (_) {
      // Initial fix may time out indoors; stream listener will retry.
    }

    _positionSubscription = widget.locationService
        .watchPosition(distanceFilterMeters: 5)
        .listen(
          (position) {
            if (!mounted || _disposed) return;
            _publishPosition(position);
          },
          onError: (Object error) {
            if (!mounted || _disposed) return;
            setState(() {
              _locationMessage = 'GPS stream error: $error';
            });
          },
        );
  }

  void _stopLocationTracking() {
    _positionSubscription?.cancel();
    _positionSubscription = null;
  }

  Future<void> _publishPosition(LocationFix position) async {
    if (_details.expedition.status != ExpeditionStatus.active) {
      _stopLocationTracking();
      return;
    }

    // Throttle outgoing network pings to at most once every 3 seconds.
    final now = DateTime.now();
    if (_lastLocationSentAt != null &&
        now.difference(_lastLocationSentAt!) < const Duration(seconds: 3)) {
      if (mounted) setState(() => _myPosition = position);
      return;
    }

    setState(() => _myPosition = position);
    if (position.accuracyMeters > 200.0) {
      setState(() {
        _locationMessage =
            'Waiting for better GPS fix (±${position.accuracyMeters.toStringAsFixed(0)}m).';
      });
      return;
    }

    try {
      _lastLocationSentAt = now;
      await widget.service.updateLocation(
        expeditionId: _details.expedition.id!,
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracyMeters,
      );
      if (!mounted) return;
      setState(() {
        _locationMessage =
            'Live GPS active (±${position.accuracyMeters.toStringAsFixed(0)}m)';
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _locationMessage = 'Location sync paused: $e');
    }
  }

  Future<void> _runAction(Future<void> Function() action) async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await action();
      await _refresh();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final exp = _details.expedition;
    final isActive = exp.status == ExpeditionStatus.active;

    return Scaffold(
      appBar: AppBar(
        title: Text(exp.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: Center(
              child: StatusBadge(
                label: _streamConnected ? 'LIVE' : 'RETRYING',
                color: _streamConnected
                    ? AnveshanTheme.success
                    : AnveshanTheme.gold,
                icon: _streamConnected ? Icons.wifi : Icons.sync,
              ),
            ),
          ),
          IconButton(
            onPressed: _busy ? null : _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh room',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GoldCard(
            highlight: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'ROOM CODE',
                      style: TextStyle(
                        color: AnveshanTheme.muted,
                        fontSize: 11,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const Spacer(),
                    StatusBadge(
                      label: exp.status.name.toUpperCase(),
                      color: switch (exp.status) {
                        ExpeditionStatus.active => AnveshanTheme.success,
                        ExpeditionStatus.lobby => AnveshanTheme.goldBright,
                        ExpeditionStatus.completed => AnveshanTheme.info,
                        ExpeditionStatus.cancelled => AnveshanTheme.danger,
                        ExpeditionStatus.paused => AnveshanTheme.muted,
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      exp.roomCode,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: AnveshanTheme.goldBright,
                        letterSpacing: 4,
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Share / Copy Room Code',
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: exp.roomCode),
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Room code ${exp.roomCode} copied to clipboard!',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.share, color: AnveshanTheme.gold),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Site #${exp.heritageSiteId} • ${_details.members.length}/${exp.maxMembers} members',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (exp.status == ExpeditionStatus.lobby && _isHost)
                      ElevatedButton(
                        onPressed: _busy
                            ? null
                            : () => _runAction(
                                () => widget.service.startExpedition(exp.id!),
                              ),
                        child: const Text('Start Expedition'),
                      )
                    else if (exp.status == ExpeditionStatus.lobby)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          'Waiting for host to start...',
                          style: TextStyle(color: AnveshanTheme.gold),
                        ),
                      ),
                    if (_isHost &&
                        (exp.status == ExpeditionStatus.active ||
                            exp.status == ExpeditionStatus.lobby))
                      OutlinedButton(
                        onPressed: _busy
                            ? null
                            : () => _runAction(
                                () => widget.service.endExpedition(exp.id!),
                              ),
                        child: const Text('End Expedition'),
                      ),
                    OutlinedButton(
                      onPressed: _busy
                          ? null
                          : () async {
                              try {
                                _reconnectTimer?.cancel();
                                _subscription?.cancel();
                                _stopLocationTracking();
                                await widget.service.leaveExpedition(exp.id!);
                                if (context.mounted) {
                                  Navigator.of(context).pop();
                                }
                              } catch (e) {
                                if (!mounted) return;
                                setState(() => _error = '$e');
                              }
                            },
                      child: const Text('Leave'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_details.gameState?.stage == ExpeditionStage.lobby ||
              exp.status == ExpeditionStatus.lobby) ...[
            const SizedBox(height: 14),
            ExpeditionItineraryCard(
              destinations: _details.destinations ?? const [],
              allSites: _allSites,
              isHost: _isHost,
              busy: _busy,
              onSuggestSite: (siteId) => _runAction(
                () => widget.service.suggestDestination(
                  expeditionId: exp.id!,
                  heritageSiteId: siteId,
                ),
              ),
              onToggleVote: (siteId) => _runAction(
                () => widget.service.toggleDestinationVote(
                  expeditionId: exp.id!,
                  heritageSiteId: siteId,
                ),
              ),
              onConfirmItinerary: (orderedIds) => _runAction(
                () => widget.service.confirmItinerary(
                  expeditionId: exp.id!,
                  orderedSiteIds: orderedIds,
                ),
              ),
            ),
          ] else if (_details.gameState != null) ...[
            const SizedBox(height: 14),
            _buildActiveGameplaySection(context, _details.gameState!),
          ] else ...[
            const SizedBox(height: 14),
            AnveshanErrorView(
              message: 'Synchronizing expedition stage...',
              onRetry: _refresh,
            ),
          ],
          if (isActive) ...[
            const SizedBox(height: 14),
            ValueListenableBuilder<int>(
              valueListenable: _gpsUiTick,
              builder: (context, _, _) => GoldCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.gps_fixed,
                          size: 16,
                          color: AnveshanTheme.gold,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Live Expedition GPS',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        StatusBadge(
                          label: _positionSubscription != null ? 'AUTO' : 'OFF',
                          color: _positionSubscription != null
                              ? AnveshanTheme.success
                              : AnveshanTheme.muted,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _locationMessage ??
                          'Foreground-only GPS shares your position with active room members.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    if (_locationStatus == LocationAccessStatus.denied ||
                        _locationStatus ==
                            LocationAccessStatus.serviceDisabled) ...[
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        children: [
                          OutlinedButton(
                            onPressed: _startLocationTracking,
                            child: const Text('Retry Permission'),
                          ),
                          if (_locationStatus ==
                              LocationAccessStatus.serviceDisabled)
                            OutlinedButton(
                              onPressed:
                                  widget.locationService.openLocationSettings,
                              child: const Text('Location Settings'),
                            ),
                        ],
                      ),
                    ],
                    if (_locationStatus ==
                        LocationAccessStatus.deniedForever) ...[
                      const SizedBox(height: 10),
                      OutlinedButton(
                        onPressed: widget.locationService.openAppSettings,
                        child: const Text('Open App Settings'),
                      ),
                    ],
                    if (_myPosition != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        'You: ${_myPosition!.latitude.toStringAsFixed(5)}, '
                        '${_myPosition!.longitude.toStringAsFixed(5)}',
                        style: const TextStyle(
                          color: AnveshanTheme.goldBright,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                    if (_locationsByUserId.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      ..._locationsByUserId.values.map(
                        (loc) {
                          final ageSeconds = DateTime.now()
                              .difference(loc.updatedAt.toLocal())
                              .inSeconds;
                          final stale = ageSeconds > 60;
                          final ageLabel = ageSeconds < 5
                              ? 'just now'
                              : stale
                              ? 'STALE (${ageSeconds}s ago)'
                              : '${ageSeconds}s ago';
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Text(
                              '${loc.username}: ${loc.latitude.toStringAsFixed(5)}, '
                              '${loc.longitude.toStringAsFixed(5)} • $ageLabel',
                              style: TextStyle(
                                color: stale
                                    ? AnveshanTheme.muted
                                    : AnveshanTheme.info,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
          if (_recentEvents.isNotEmpty) ...[
            const SizedBox(height: 14),
            GoldCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LIVE ACTIVITY',
                    style: TextStyle(
                      color: AnveshanTheme.gold,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  ..._recentEvents.map(
                    (msg) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '• $msg',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          if (_error != null) ...[
            const SizedBox(height: 12),
            AnveshanErrorView(message: _error!, onRetry: _refresh),
          ],
          const SizedBox(height: 20),
          SectionHeader(
            subtitle: 'Live Party Leaderboard',
            title: 'Members (${_details.members.length})',
          ),
          const SizedBox(height: 10),
          ..._details.members.map(
            (m) {
              final online = _presenceByUserId[m.userProfileId] ?? false;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GoldCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            backgroundColor: AnveshanTheme.surfaceElevated,
                            foregroundColor: AnveshanTheme.goldBright,
                            child: Text(
                              m.displayName.isNotEmpty
                                  ? m.displayName[0].toUpperCase()
                                  : '?',
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: online
                                    ? AnveshanTheme.success
                                    : AnveshanTheme.muted,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AnveshanTheme.surface,
                                  width: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              m.displayName,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '@${m.username} • ${m.role.name.toUpperCase()}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${m.score} XP',
                        style: const TextStyle(
                          color: AnveshanTheme.goldBright,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActiveGameplaySection(
    BuildContext context,
    ExpeditionState gs,
  ) {
    final exp = _details.expedition;
    final dests = _details.destinations ?? const [];
    final selected = dests.where((d) => d.isSelected).toList();
    final stopCount = selected.isNotEmpty ? selected.length : 1;
    final stopNum = (gs.currentDestinationIndex + 1).clamp(1, stopCount);
    final currentDest = selected
        .where((d) => d.heritageSiteId == gs.currentHeritageSiteId)
        .firstOrNull;
    final myId = _myProfileId ?? 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GoldCard(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              StatusBadge(
                label: 'STOP $stopNum / $stopCount',
                color: AnveshanTheme.goldBright,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  currentDest?.siteName ?? 'Heritage Exploration',
                  style: Theme.of(context).textTheme.titleSmall,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              StatusBadge(
                label: gs.stage.name.toUpperCase(),
                color: AnveshanTheme.info,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        AnimatedSwitcher(
          duration: AnveshanMotion.resolve(context, AnveshanMotion.tabSwitch),
          switchInCurve: AnveshanMotion.easeOut,
          switchOutCurve: Curves.easeIn,
          child: KeyedSubtree(
            key: ValueKey(
              'stage_${gs.stage.name}_${gs.currentHeritageSiteId}_${gs.currentChallengeId}',
            ),
            child:
                (gs.stage == ExpeditionStage.heritageIntro ||
                    gs.stage == ExpeditionStage.heritageVideo ||
                    gs.stage == ExpeditionStage.historicalDiscovery)
                ? (_stageAssetError != null
                      ? AnveshanErrorView(
                          message: _stageAssetError!,
                          onRetry: () {
                            _loadedSiteId = null;
                            _syncStageAssets();
                          },
                        )
                      : ExpeditionDiscoveryStageView(
                          stage: gs.stage,
                          bundle: _discoveryBundle,
                          loading: _loadingStageAssets,
                        ))
                : gs.stage == ExpeditionStage.teamQuiz
                ? ExpeditionTeamQuizStageView(
                    challenge: _activeChallenge,
                    gameState: gs,
                    myProfileId: myId,
                    totalMembers: _details.members.length,
                    busy: _busy,
                    onSubmitAnswer: (ans) => _runAction(
                      () => widget.service.submitExpeditionQuizAnswer(
                        expeditionId: exp.id!,
                        challengeId: gs.currentChallengeId!,
                        answerText: ans,
                      ),
                    ),
                  )
                : gs.stage == ExpeditionStage.geoguessr
                ? ExpeditionGeoGuessrStageView(
                    gameState: gs,
                    myProfileId: myId,
                    totalMembers: _details.members.length,
                    busy: _busy,
                    onSubmitGuess: (lat, lon) => _runAction(
                      () => widget.service.submitExpeditionGeoGuess(
                        expeditionId: exp.id!,
                        latitude: lat,
                        longitude: lon,
                      ),
                    ),
                  )
                : ExpeditionResultsStageView(
                    gameState: gs,
                    geoResults: _geoResults,
                    members: _details.members,
                    destinations: dests,
                  ),
          ),
        ),
        if (_isHost && gs.stage != ExpeditionStage.completed) ...[
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _busy
                  ? null
                  : () => _runAction(
                      () => widget.service.advanceExpeditionStage(
                        expeditionId: exp.id!,
                      ),
                    ),
              icon: const Icon(Icons.skip_next),
              label: Text(
                switch (gs.stage) {
                  ExpeditionStage.heritageIntro => 'Next: Street & Media',
                  ExpeditionStage.heritageVideo => 'Next: Historical Facts',
                  ExpeditionStage.historicalDiscovery => 'Next: Team Quiz',
                  ExpeditionStage.teamQuiz => 'Next Question / GeoGuessr',
                  ExpeditionStage.geoguessr => 'Reveal Site Results',
                  ExpeditionStage.siteResults =>
                    stopNum < stopCount
                        ? 'Next Heritage Site'
                        : 'Complete Expedition',
                  _ => 'Continue',
                },
              ),
            ),
          ),
        ],
      ],
    );
  }
}
