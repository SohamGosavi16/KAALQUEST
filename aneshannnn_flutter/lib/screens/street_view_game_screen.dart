import 'dart:async';
import 'dart:ui' as ui;

import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:maplibre_gl/maplibre_gl.dart';

import '../services/anveshan_service.dart';
import '../theme/anveshan_theme.dart';
import '../utils/geo_helpers.dart';
import '../utils/map_style_loader.dart';
import '../widgets/anveshan_widgets.dart';
import '../widgets/street_view_panorama.dart';

/// Street View Guess Challenge: 5-round monument + MapLibre guessing game.
class StreetViewGameScreen extends StatefulWidget {
  final AnveshanService service;
  final TileProvider? tileProvider;

  const StreetViewGameScreen({
    super.key,
    required this.service,
    this.tileProvider,
  });

  @override
  State<StreetViewGameScreen> createState() => _StreetViewGameScreenState();
}

class _StreetViewGameScreenState extends State<StreetViewGameScreen>
    with WidgetsBindingObserver {
  StreetViewRoundView? _round;
  StreetViewRoundReveal? _reveal;
  StreetViewGameResult? _finalResult;

  int? _selectedSiteId;
  ll.LatLng? _guessedPoint;
  bool _mapExpanded = false;

  MapLibreMapController? _mapLibreController;
  Symbol? _guessSymbol;
  String _styleString = MapStyleLoader.fallbackUrl;
  bool _styleLoaded = false;

  static const String _guessPinId = 'anveshan-guess-pin';
  static Uint8List? _cachedPinBytes;

  Timer? _countdownTimer;
  final ValueNotifier<int> _secondsRemaining = ValueNotifier<int>(60);

  bool _busy = false;
  String? _error;

  bool _loadingLists = true;
  List<StreetViewGameResult> _history = [];
  List<StreetViewGameResult> _leaderboard = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_initStyle());
    _loadMeta();
  }

  Future<void> _initStyle() async {
    final s = await MapStyleLoader.loadDarkWorldStyle();
    if (!mounted) return;
    setState(() => _styleString = s);
  }

  Future<Uint8List> _renderGuessPinPng() async {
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

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        _round != null &&
        _reveal == null) {
      _syncTimerFromExpiry(_round!.expiresAt);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _countdownTimer?.cancel();
    _secondsRemaining.dispose();
    super.dispose();
  }

  Future<void> _loadMeta() async {
    setState(() => _loadingLists = true);
    try {
      final results = await Future.wait([
        widget.service.getStreetViewHistory(limit: 10),
        widget.service.getStreetViewLeaderboard(limit: 10),
      ]);
      if (!mounted) return;
      setState(() {
        _history = results[0];
        _leaderboard = results[1];
        _loadingLists = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loadingLists = false);
    }
  }

  Future<void> _startGame() async {
    setState(() {
      _busy = true;
      _error = null;
      _reveal = null;
      _finalResult = null;
      _selectedSiteId = null;
      _guessedPoint = null;
      _guessSymbol = null;
    });
    try {
      final round = await widget.service.startStreetViewGame(rounds: 5);
      if (!mounted) return;
      setState(() {
        _round = round;
        _busy = false;
      });
      _startTimer(round.expiresAt);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  Future<void> _nextRound() async {
    final current = _round;
    if (current == null) return;
    setState(() {
      _busy = true;
      _error = null;
      _reveal = null;
      _selectedSiteId = null;
      _guessedPoint = null;
      _guessSymbol = null;
    });
    try {
      final next = await widget.service.getStreetViewRound(
        current.gameId,
        current.roundNumber + 1,
      );
      if (!mounted) return;
      setState(() {
        _round = next;
        _busy = false;
      });
      _startTimer(next.expiresAt);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  Future<void> _submitGuess() async {
    final round = _round;
    if (round == null || _busy || _reveal != null) return;
    _countdownTimer?.cancel();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final reveal = await widget.service.submitStreetViewGuess(
        roundId: round.roundId,
        guessedSiteId: _selectedSiteId,
        guessedLatitude: _guessedPoint?.latitude,
        guessedLongitude: _guessedPoint?.longitude,
      );
      if (!mounted) return;
      setState(() {
        _reveal = reveal;
        _finalResult = reveal.finalResult;
        _busy = false;
      });
      if (reveal.gameCompleted) {
        _loadMeta();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _busy = false;
      });
    }
  }

  Future<void> _onMapLibreTap(LatLng coords) async {
    if (_busy) return;
    setState(() {
      _guessedPoint = ll.LatLng(coords.latitude, coords.longitude);
    });
    final controller = _mapLibreController;
    if (controller == null || !_styleLoaded) return;
    if (_guessSymbol != null) {
      await controller.updateSymbol(
        _guessSymbol!,
        SymbolOptions(geometry: coords),
      );
    } else {
      _guessSymbol = await controller.addSymbol(
        SymbolOptions(
          geometry: coords,
          iconImage: _guessPinId,
          iconSize: 0.72,
          iconAnchor: 'bottom',
          draggable: true,
        ),
      );
    }
  }

  void _updateGuessPointFromDrag(LatLng current) {
    if (_busy || !mounted) return;
    setState(() {
      _guessedPoint = ll.LatLng(current.latitude, current.longitude);
    });
  }

  void _startTimer(DateTime expiresAt) {
    _countdownTimer?.cancel();
    _syncTimerFromExpiry(expiresAt);
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      _syncTimerFromExpiry(expiresAt);
    });
  }

  void _syncTimerFromExpiry(DateTime expiresAt) {
    final remaining = expiresAt.difference(DateTime.now().toUtc()).inSeconds;
    if (remaining <= 0) {
      _countdownTimer?.cancel();
      _secondsRemaining.value = 0;
      if (_reveal == null && !_busy) {
        _submitGuess();
      }
    } else {
      _secondsRemaining.value = remaining;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finalResult != null && _reveal != null && _reveal!.gameCompleted) {
      return _buildFinalResults(context);
    }
    if (_reveal != null) {
      return _buildRoundReveal(context);
    }
    if (_round != null) {
      return _buildActiveRound(context);
    }
    return _buildIntro(context);
  }

  Widget _buildIntro(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionHeader(
          subtitle: 'GeoGuessr Mode',
          title: 'Street View Guess',
        ),
        const SizedBox(height: 12),
        GoldCard(
          highlight: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.streetview, color: AnveshanTheme.gold, size: 22),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '5 Rounds • 60 Seconds Each • Max 25,000 Pts',
                      style: TextStyle(
                        color: AnveshanTheme.goldBright,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Inspect the Mapillary street-level view (or Wikimedia Commons '
                'fallback photograph), identify the monument (+2,000 pts), and '
                'pin its location on MapLibre (up to +3,000 pts).',
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _busy ? null : _startGame,
                  icon: const Icon(Icons.play_arrow),
                  label: Text(
                    _busy ? 'Starting...' : 'Start 5-Round Challenge',
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: 12),
          AnveshanErrorView(message: _error!, onRetry: _startGame),
        ],
        const SizedBox(height: 20),
        const SectionHeader(
          subtitle: 'Hall of Explorers',
          title: 'Top Scores',
        ),
        const SizedBox(height: 10),
        if (_loadingLists)
          const AnveshanLoadingView(message: 'Loading leaderboard...')
        else if (_leaderboard.isEmpty)
          const AnveshanEmptyView(
            icon: Icons.emoji_events_outlined,
            title: 'No completed games yet',
            message:
                'Complete a 5-round Street View challenge to set the first score.',
          )
        else
          ..._leaderboard.asMap().entries.map(
            (entry) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GoldCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    StatusBadge(
                      label: '#${entry.key + 1}',
                      color: AnveshanTheme.goldBright,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${entry.value.correctMonumentsCount} monuments • '
                        'avg ${formatDistance(entry.value.averageDistanceMeters)}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Text(
                      '${entry.value.totalScore} pts',
                      style: const TextStyle(
                        color: AnveshanTheme.goldBright,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (_history.isNotEmpty) ...[
          const SizedBox(height: 16),
          const SectionHeader(
            subtitle: 'Your Runs',
            title: 'Recent Games',
          ),
          const SizedBox(height: 8),
          ..._history
              .take(5)
              .map(
                (h) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: GoldCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${h.totalScore} pts • +${h.xpAwarded} XP',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Text(
                          '${h.correctMonumentsCount} correct',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
        ],
      ],
    );
  }

  Widget _buildActiveRound(BuildContext context) {
    final round = _round!;
    final useFlutterMapForTest = widget.tileProvider != null;

    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Row(
          children: [
            StatusBadge(
              label: 'ROUND ${round.roundNumber}/${round.totalRounds}',
              color: AnveshanTheme.goldBright,
            ),
            const Spacer(),
            ValueListenableBuilder<int>(
              valueListenable: _secondsRemaining,
              builder: (_, seconds, _) => StatusBadge(
                label: '${seconds}s',
                color: seconds <= 10
                    ? AnveshanTheme.danger
                    : AnveshanTheme.info,
                icon: Icons.timer_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 210,
          child: StreetViewPanorama(
            imageUrl: round.imageUrl,
            imagerySource: round.imagerySource,
            attribution: round.attribution,
            isPanoramic: round.isPanoramic,
            imageryDate: round.imageryDate,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          '1. Identify the Monument (+2,000 pts)',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: round.options
              .map(
                (opt) => ChoiceChip(
                  label: Text(opt.name),
                  selected: _selectedSiteId == opt.siteId,
                  selectedColor: AnveshanTheme.gold.withValues(alpha: 0.25),
                  onSelected: _busy
                      ? null
                      : (_) => setState(() => _selectedSiteId = opt.siteId),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Text(
                '2. Pin Location on MapLibre (+3,000 pts)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _mapExpanded = !_mapExpanded),
              icon: Icon(
                _mapExpanded ? Icons.expand_less : Icons.expand_more,
                color: AnveshanTheme.gold,
              ),
              label: Text(_mapExpanded ? 'Compact' : 'Expand'),
            ),
          ],
        ),
        SizedBox(
          height: _mapExpanded ? 260 : 170,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: useFlutterMapForTest
                ? FlutterMap(
                    options: MapOptions(
                      initialCenter: const ll.LatLng(22.9734, 78.6569),
                      initialZoom: 4.3,
                      onTap: (_, point) {
                        if (!_busy) {
                          setState(() => _guessedPoint = point);
                        }
                      },
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                        userAgentPackageName: 'com.anveshan.app',
                        tileProvider: widget.tileProvider,
                      ),
                      if (_guessedPoint != null)
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: _guessedPoint!,
                              width: 34,
                              height: 34,
                              child: const Icon(
                                Icons.location_on,
                                color: AnveshanTheme.goldBright,
                                size: 32,
                              ),
                            ),
                          ],
                        ),
                    ],
                  )
                : MapLibreMap(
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
                      _mapLibreController = c;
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
                          _updateGuessPointFromDrag(current);
                        },
                      );
                    },
                    onStyleLoadedCallback: () async {
                      _styleLoaded = true;
                      final ctrl = _mapLibreController;
                      if (ctrl != null) {
                        _cachedPinBytes ??= await _renderGuessPinPng();
                        await ctrl.addImage(_guessPinId, _cachedPinBytes!);
                        if (_guessedPoint != null) {
                          await _onMapLibreTap(
                            LatLng(
                              _guessedPoint!.latitude,
                              _guessedPoint!.longitude,
                            ),
                          );
                        }
                      }
                    },
                    onMapClick: (_, coords) => _onMapLibreTap(coords),
                  ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          _guessedPoint == null
              ? 'Tap anywhere on the MapLibre map to place your guess pin.'
              : 'Pinned: ${_guessedPoint!.latitude.toStringAsFixed(4)}, '
                    '${_guessedPoint!.longitude.toStringAsFixed(4)}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (_error != null) ...[
          const SizedBox(height: 10),
          AnveshanErrorView(message: _error!, onRetry: _submitGuess),
        ],
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _busy ? null : _submitGuess,
            icon: const Icon(Icons.check_circle_outline),
            label: Text(_busy ? 'Scoring...' : 'Lock & Submit Guess'),
          ),
        ),
      ],
    );
  }

  Widget _buildRoundReveal(BuildContext context) {
    final r = _reveal!;
    final actual = ll.LatLng(r.actualLatitude, r.actualLongitude);
    final guessed = (r.guessedLatitude != null && r.guessedLongitude != null)
        ? ll.LatLng(r.guessedLatitude!, r.guessedLongitude!)
        : null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        StatusBadge(
          label: r.isTimedOut
              ? 'TIME EXPIRED'
              : (r.isCorrectMonument ? 'CORRECT MONUMENT' : 'WRONG MONUMENT'),
          color: r.isCorrectMonument
              ? AnveshanTheme.success
              : AnveshanTheme.danger,
        ),
        const SizedBox(height: 10),
        Text(
          r.correctSiteName,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 210,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: FlutterMap(
              options: MapOptions(
                initialCenter: actual,
                initialZoom: guessed == null ? 10 : 5,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.anveshan.app',
                  tileProvider: widget.tileProvider,
                ),
                if (guessed != null)
                  PolylineLayer(
                    polylines: [
                      Polyline(
                        points: [guessed, actual],
                        color: AnveshanTheme.goldBright,
                        strokeWidth: 2.5,
                      ),
                    ],
                  ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: actual,
                      width: 36,
                      height: 36,
                      child: const Icon(
                        Icons.flag,
                        color: AnveshanTheme.success,
                        size: 30,
                      ),
                    ),
                    if (guessed != null)
                      Marker(
                        point: guessed,
                        width: 36,
                        height: 36,
                        child: const Icon(
                          Icons.location_on,
                          color: AnveshanTheme.goldBright,
                          size: 30,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        GoldCard(
          highlight: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '+${r.totalScore} points',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text('Monument: +${r.monumentScore} pts'),
              Text(
                'Location: +${r.locationScore} pts'
                '${r.distanceMeters != null ? ' (${formatDistance(r.distanceMeters!)} away)' : ' (no pin placed)'}',
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: _busy ? null : _nextRound,
          icon: const Icon(Icons.arrow_forward),
          label: Text(_busy ? 'Loading...' : 'Next Round'),
        ),
      ],
    );
  }

  Widget _buildFinalResults(BuildContext context) {
    final res = _finalResult!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const SectionHeader(
          subtitle: 'Expedition Complete',
          title: 'Final Results',
        ),
        const SizedBox(height: 12),
        GoldCard(
          highlight: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${res.totalScore} / 25,000 pts',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AnveshanTheme.goldBright,
                ),
              ),
              const SizedBox(height: 10),
              Text('Correct Monuments: ${res.correctMonumentsCount}'),
              Text(
                'Average Distance: ${formatDistance(res.averageDistanceMeters)}',
              ),
              Text('XP Awarded: +${res.xpAwarded} XP'),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      _round = null;
                      _reveal = null;
                      _finalResult = null;
                    });
                    _loadMeta();
                  },
                  icon: const Icon(Icons.replay),
                  label: const Text('Play Again / View Leaderboard'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
