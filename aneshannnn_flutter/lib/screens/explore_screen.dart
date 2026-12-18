import 'dart:async';
import 'dart:ui' as ui;

import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:maplibre_gl/maplibre_gl.dart';

import '../services/anveshan_service.dart';
import '../services/location_service.dart';
import '../theme/anveshan_theme.dart';
import '../utils/geo_helpers.dart';
import '../utils/map_style_loader.dart';
import '../widgets/anveshan_transitions.dart';
import '../widgets/anveshan_widgets.dart';
import 'heritage_detail_screen.dart';

/// Optional builder hook allowing widget tests to supply a lightweight map
/// surface without initializing native MapLibre GL views.
typedef ExploreMapBuilder =
    Widget Function(
      BuildContext context,
      List<HeritageSite> sites,
      LocationFix? playerLocation,
      void Function(HeritageSite site) onSiteTap,
    );

@immutable
class _ExploreUiState {
  final bool loadingSites;
  final String? sitesError;
  final List<HeritageSite> allSites;
  final List<HeritageSite> invalidSites;
  final LocationFix? myLocation;
  final LocationAccessStatus? gpsStatus;
  final String? gpsBanner;
  final bool locating;
  final String? mapError;
  final double selectedRadiusMeters;
  final String? selectedDistrict;
  final String? selectedCategory;
  final String? selectedUnescoCategory;
  final String? selectedCountry;
  final bool nearbyOnly;
  final String searchQuery;
  final int? selectedSiteId;
  final int totalCount;
  final List<HeritageCluster> clusters;
  final List<NearbyHeritageSite> visibleSites;

  const _ExploreUiState({
    this.loadingSites = true,
    this.sitesError,
    this.allSites = const [],
    this.invalidSites = const [],
    this.myLocation,
    this.gpsStatus,
    this.gpsBanner,
    this.locating = false,
    this.mapError,
    this.selectedRadiusMeters = 50000.0,
    this.selectedDistrict,
    this.selectedCategory,
    this.selectedUnescoCategory,
    this.selectedCountry,
    this.nearbyOnly = false,
    this.searchQuery = '',
    this.selectedSiteId,
    this.totalCount = 0,
    this.clusters = const [],
    this.visibleSites = const [],
  });

  static List<HeritageSite> filterSites(
    List<HeritageSite> sites, {
    String? district,
    String? category,
    String query = '',
  }) {
    final q = query.trim().toLowerCase();
    return sites.where((s) {
      if (district != null &&
          (s.district ?? '').toLowerCase() != district.toLowerCase()) {
        return false;
      }
      if (category != null &&
          s.category.toLowerCase() != category.toLowerCase()) {
        return false;
      }
      if (q.isNotEmpty) {
        final hay =
            '${s.name} ${s.city} ${s.district ?? ''} ${s.taluka ?? ''} ${s.state} ${s.country} ${s.region ?? ''} ${s.unescoId ?? ''} ${s.unescoCategory ?? ''} ${s.category}'
                .toLowerCase();
        if (!hay.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  List<HeritageSite> get filteredAllSites => filterSites(
    allSites,
    district: selectedDistrict,
    category: selectedCategory,
    query: searchQuery,
  );

  _ExploreUiState copyWith({
    bool? loadingSites,
    String? sitesError,
    bool clearSitesError = false,
    List<HeritageSite>? allSites,
    List<HeritageSite>? invalidSites,
    LocationFix? myLocation,
    LocationAccessStatus? gpsStatus,
    String? gpsBanner,
    bool clearGpsBanner = false,
    bool? locating,
    String? mapError,
    bool clearMapError = false,
    double? selectedRadiusMeters,
    String? selectedDistrict,
    bool clearDistrict = false,
    String? selectedCategory,
    bool clearCategory = false,
    String? selectedUnescoCategory,
    bool clearUnescoCategory = false,
    String? selectedCountry,
    bool clearCountry = false,
    bool? nearbyOnly,
    String? searchQuery,
    int? selectedSiteId,
    int? totalCount,
    List<HeritageCluster>? clusters,
  }) {
    final nextSites = allSites ?? this.allSites;
    final nextLoc = myLocation ?? this.myLocation;
    final nextRadius = selectedRadiusMeters ?? this.selectedRadiusMeters;
    final nextDistrict = clearDistrict
        ? null
        : (selectedDistrict ?? this.selectedDistrict);
    final nextCategory = clearCategory
        ? null
        : (selectedCategory ?? this.selectedCategory);
    final nextUnescoCat = clearUnescoCategory
        ? null
        : (selectedUnescoCategory ?? this.selectedUnescoCategory);
    final nextCountry = clearCountry
        ? null
        : (selectedCountry ?? this.selectedCountry);
    final nextNearbyOnly = nearbyOnly ?? this.nearbyOnly;
    final nextQuery = searchQuery ?? this.searchQuery;
    final filtered = filterSites(
      nextSites,
      district: nextDistrict,
      category: nextCategory,
      query: nextQuery,
    );
    final nextVisible = (nextLoc == null || !nextNearbyOnly)
        ? filtered
              .map(
                (s) => NearbyHeritageSite(
                  site: s,
                  distanceMeters: nextLoc == null
                      ? -1
                      : calculateDistanceMeters(
                          nextLoc.latitude,
                          nextLoc.longitude,
                          s.latitude,
                          s.longitude,
                        ),
                ),
              )
              .toList()
        : computeNearbySites(
            sites: filtered,
            userLat: nextLoc.latitude,
            userLon: nextLoc.longitude,
            radiusMeters: nextRadius,
          );

    return _ExploreUiState(
      loadingSites: loadingSites ?? this.loadingSites,
      sitesError: clearSitesError ? null : (sitesError ?? this.sitesError),
      allSites: nextSites,
      invalidSites: invalidSites ?? this.invalidSites,
      myLocation: nextLoc,
      gpsStatus: gpsStatus ?? this.gpsStatus,
      gpsBanner: clearGpsBanner ? null : (gpsBanner ?? this.gpsBanner),
      locating: locating ?? this.locating,
      mapError: clearMapError ? null : (mapError ?? this.mapError),
      selectedRadiusMeters: nextRadius,
      selectedDistrict: nextDistrict,
      selectedCategory: nextCategory,
      selectedUnescoCategory: nextUnescoCat,
      selectedCountry: nextCountry,
      nearbyOnly: nextNearbyOnly,
      searchQuery: nextQuery,
      selectedSiteId: selectedSiteId ?? this.selectedSiteId,
      totalCount: totalCount ?? this.totalCount,
      clusters: clusters ?? this.clusters,
      visibleSites: nextVisible,
    );
  }
}

/// Interactive Live Heritage Map powered by MapLibre + OpenFreeMap
/// (`https://tiles.openfreemap.org/styles/liberty`, no API key required).
class ExploreScreen extends StatefulWidget {
  final AnveshanService service;
  final void Function(HeritageSite site)? onOpenSiteChallenges;
  final VoidCallback? onOpenProfile;
  final LocationService locationService;
  final ExploreMapBuilder? mapBuilder;
  final ValueListenable<int>? activeTabNotifier;
  final int tabIndex;

  const ExploreScreen({
    super.key,
    required this.service,
    this.onOpenSiteChallenges,
    this.onOpenProfile,
    this.locationService = const LocationService(),
    this.mapBuilder,
    this.activeTabNotifier,
    this.tabIndex = 0,
  });

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen>
    with WidgetsBindingObserver {
  // OpenFreeMap Dark style with progressive country, ocean, and city labels.
  static const String _fallbackMapStyle = MapStyleLoader.fallbackUrl;
  static const LatLng _defaultCenter = LatLng(20.0, 0.0);
  static const double _defaultZoom = 1.4;
  static const List<double> _radiusOptions = [
    5000.0,
    15000.0,
    50000.0,
    double.infinity,
  ];

  final ValueNotifier<_ExploreUiState> _ui = ValueNotifier(
    const _ExploreUiState(),
  );
  final GlobalKey _mapSurfaceKey = GlobalKey(debugLabel: 'explore-map-surface');
  final TextEditingController _searchController = TextEditingController();
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();
  final Map<String, GlobalHeritageResult> _globalCache = {};

  MapLibreMapController? _mapController;
  final Map<String, HeritageSite> _siteBySymbolId = {};
  final Map<int, Symbol> _symbolBySiteId = {};
  final Map<int, ({double lat, double lon, String name})> _syncedSiteCoords =
      {};
  final List<Circle> _clusterCircles = [];
  final List<Symbol> _clusterSymbols = [];
  final Map<String, HeritageCluster> _clusterBySymbolId = {};
  Circle? _playerCircle;
  LocationFix? _lastRenderedPlayerFix;
  Timer? _gpsTimer;
  Timer? _cameraDebounce;
  Timer? _searchDebounce;
  Timer? _styleFallbackTimer;
  String? _activeStyle;
  AnveshanMapStyle _mapStyle = AnveshanMapStyle.standard;
  bool _styleLoading = false;
  bool _styleMenuOpen = false;
  int _styleSwitchSeq = 0;
  int _sitesLoadSeq = 0;
  double _currentZoom = _defaultZoom;
  List<String> _countries = const [];

  bool _styleReady = false;
  bool _syncingAnnotations = false;
  bool _pendingAnnotationSync = false;
  String _lastSyncedSiteSignature = '';

  int _initCount = 0;
  int _disposeCount = 0;
  int _mapCreatedCount = 0;
  int _styleLoadedCount = 0;
  int _cameraUpdateCount = 0;
  int _annotationSyncCount = 0;

  void _logPerf(String event) {
    if (kDebugMode) {
      debugPrint('[ANVESHAN_MAP_PERF] $event');
    }
  }

  bool get _isTabVisible =>
      widget.activeTabNotifier == null ||
      widget.activeTabNotifier!.value == widget.tabIndex;

  @override
  void initState() {
    super.initState();
    _initCount++;
    _logPerf('initState count=$_initCount style=${MapStyleLoader.assetPath}');
    WidgetsBinding.instance.addObserver(this);
    widget.activeTabNotifier?.addListener(_onTabChanged);
    unawaited(_initStyle());
    unawaited(_loadSites());
    // Defer initial GPS permission/fix check until after the first frame paints
    // so it does not contend with MapLibre TextureView initialization.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_initGps());
      }
    });
  }

  Future<void> _initStyle() async {
    final resolved = await MapStyleLoader.loadStyle(_mapStyle);
    if (!mounted) return;
    setState(() => _activeStyle = resolved);
  }

  Future<void> _selectMapStyle(AnveshanMapStyle nextStyle) async {
    if (_styleMenuOpen) {
      setState(() => _styleMenuOpen = false);
    }
    if (_mapStyle == nextStyle && _activeStyle != null) {
      return;
    }
    final seq = ++_styleSwitchSeq;
    setState(() {
      _mapStyle = nextStyle;
      _styleLoading = widget.mapBuilder == null;
    });
    final resolved = await MapStyleLoader.loadStyle(nextStyle);
    if (!mounted || seq != _styleSwitchSeq) return;

    if (widget.mapBuilder != null) {
      setState(() {
        _activeStyle = resolved;
        _styleLoading = false;
      });
      return;
    }

    _styleFallbackTimer?.cancel();
    _styleReady = false;
    setState(() => _activeStyle = resolved);

    _styleFallbackTimer = Timer(const Duration(seconds: 8), () async {
      if (!mounted || _styleReady || seq != _styleSwitchSeq) return;
      if (nextStyle == AnveshanMapStyle.satellite) {
        final stdStyle = await MapStyleLoader.loadStyle(
          AnveshanMapStyle.standard,
        );
        if (!mounted || seq != _styleSwitchSeq) return;
        setState(() {
          _mapStyle = AnveshanMapStyle.standard;
          _activeStyle = stdStyle;
          _styleLoading = false;
        });
        _ui.value = _ui.value.copyWith(
          mapError:
              'Satellite imagery unavailable; switched back to Default map.',
        );
      } else if (_activeStyle != _fallbackMapStyle) {
        setState(() {
          _activeStyle = _fallbackMapStyle;
          _styleLoading = false;
        });
      }
    });
  }

  void _onTabChanged() {
    if (_isTabVisible) {
      _startPeriodicGps();
    } else {
      _stopPeriodicGps();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _stopPeriodicGps();
    } else if (state == AppLifecycleState.resumed && _isTabVisible) {
      _startPeriodicGps();
    }
  }

  @override
  void dispose() {
    _disposeCount++;
    _logPerf('dispose count=$_disposeCount');
    widget.activeTabNotifier?.removeListener(_onTabChanged);
    WidgetsBinding.instance.removeObserver(this);
    _stopPeriodicGps();
    _cameraDebounce?.cancel();
    _searchDebounce?.cancel();
    _styleFallbackTimer?.cancel();
    _mapController?.onSymbolTapped.remove(_onSymbolTapped);
    _searchController.dispose();
    _sheetController.dispose();
    _ui.dispose();
    super.dispose();
  }

  Future<void> _loadCountries() async {
    if (widget.mapBuilder != null || _countries.isNotEmpty) return;
    try {
      final list = await widget.service.listCountries();
      if (mounted) {
        setState(() => _countries = list);
      }
    } catch (_) {}
  }

  Future<void> _loadSites() async {
    final seq = ++_sitesLoadSeq;
    _ui.value = _ui.value.copyWith(loadingSites: true, clearSitesError: true);
    try {
      if (widget.mapBuilder != null) {
        final sites = await widget.service.listActiveSites(limit: 200);
        if (!mounted || seq != _sitesLoadSeq) return;
        final valid = <HeritageSite>[];
        final invalid = <HeritageSite>[];
        for (final s in sites) {
          if (s.isActive && hasValidCoordinates(s)) {
            valid.add(s);
          } else if (s.isActive) {
            invalid.add(s);
          }
        }
        _ui.value = _ui.value.copyWith(
          allSites: valid,
          invalidSites: invalid,
          totalCount: valid.length,
          clusters: const [],
          loadingSites: false,
        );
        await _syncMapAnnotations();
        return;
      }

      unawaited(_loadCountries());
      final state = _ui.value;
      final q = state.searchQuery.trim();
      double? minLat;
      double? maxLat;
      double? minLon;
      double? maxLon;
      if (_mapController != null &&
          _styleReady &&
          _currentZoom >= 3.8 &&
          q.isEmpty &&
          state.selectedCountry == null &&
          state.selectedDistrict == null &&
          !state.nearbyOnly) {
        try {
          final region = await _mapController!.getVisibleRegion();
          minLat = region.southwest.latitude;
          maxLat = region.northeast.latitude;
          minLon = region.southwest.longitude;
          maxLon = region.northeast.longitude;
        } catch (_) {}
      }

      if (state.nearbyOnly && state.myLocation != null) {
        final nearby = await widget.service.findNearbySites(
          latitude: state.myLocation!.latitude,
          longitude: state.myLocation!.longitude,
          radiusMeters: state.selectedRadiusMeters.isInfinite
              ? 200000.0
              : state.selectedRadiusMeters,
          limit: 80,
        );
        if (!mounted || seq != _sitesLoadSeq) return;
        final valid = nearby
            .map((n) => n.site)
            .where((s) => s.isActive && hasValidCoordinates(s))
            .toList();
        _ui.value = _ui.value.copyWith(
          allSites: valid,
          invalidSites: const [],
          totalCount: valid.length,
          clusters: const [],
          loadingSites: false,
        );
        await _syncMapAnnotations();
        return;
      }

      final cacheKey = [
        _currentZoom.toStringAsFixed(1),
        minLat?.toStringAsFixed(1) ?? '',
        maxLat?.toStringAsFixed(1) ?? '',
        minLon?.toStringAsFixed(1) ?? '',
        maxLon?.toStringAsFixed(1) ?? '',
        q,
        state.selectedUnescoCategory ?? '',
        state.selectedCategory ?? '',
        state.selectedCountry ?? '',
        state.selectedDistrict ?? '',
      ].join('|');

      final cached = _globalCache[cacheKey];
      final result =
          cached ??
          await widget.service.queryGlobalSites(
            minLat: minLat,
            maxLat: maxLat,
            minLon: minLon,
            maxLon: maxLon,
            zoom: _currentZoom,
            query: q.isEmpty ? null : q,
            unescoCategory: state.selectedUnescoCategory,
            appCategory: state.selectedCategory,
            country: state.selectedCountry,
            district: state.selectedDistrict,
            limit: 100,
          );
      if (cached == null) {
        if (_globalCache.length >= 16) {
          _globalCache.remove(_globalCache.keys.first);
        }
        _globalCache[cacheKey] = result;
      }
      if (!mounted || seq != _sitesLoadSeq) return;
      final valid = <HeritageSite>[];
      final invalid = <HeritageSite>[];
      for (final s in result.sites) {
        if (s.isActive && hasValidCoordinates(s)) {
          valid.add(s);
        } else if (s.isActive) {
          invalid.add(s);
        }
      }
      _ui.value = _ui.value.copyWith(
        allSites: valid,
        invalidSites: invalid,
        totalCount: result.totalCount,
        clusters: result.clusters,
        loadingSites: false,
      );
      await _syncMapAnnotations();
    } catch (e) {
      if (!mounted || seq != _sitesLoadSeq) return;
      _ui.value = _ui.value.copyWith(sitesError: '$e', loadingSites: false);
    }
  }

  Future<void> _initGps({bool centerMap = false}) async {
    if (_ui.value.locating) return;
    _ui.value = _ui.value.copyWith(locating: true);

    try {
      final status = await widget.locationService.ensureForegroundPermission();
      if (!mounted) return;

      if (status != LocationAccessStatus.granted) {
        _stopPeriodicGps();
        _ui.value = _ui.value.copyWith(
          gpsStatus: status,
          locating: false,
          gpsBanner: switch (status) {
            LocationAccessStatus.serviceDisabled =>
              'Device GPS is disabled. Showing all verified heritage sites.',
            LocationAccessStatus.denied =>
              'Location permission denied. Grant foreground access for live distances.',
            LocationAccessStatus.deniedForever =>
              'Location permission permanently denied. Enable it in app settings.',
            LocationAccessStatus.unsupported =>
              'Live GPS unavailable on this platform. Showing all verified heritage sites.',
            LocationAccessStatus.granted => null,
          },
        );
        return;
      }

      final fix = await widget.locationService.getCurrentPosition();
      if (!mounted) return;
      _ui.value = _ui.value.copyWith(
        gpsStatus: status,
        myLocation: fix,
        gpsBanner: 'GPS active (±${fix.accuracyMeters.toStringAsFixed(0)}m)',
        locating: false,
      );
      await _syncPlayerMarker();
      if (centerMap && _mapController != null) {
        _cameraUpdateCount++;
        _logPerf('cameraUpdate(gps) count=$_cameraUpdateCount');
        await _mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(
            LatLng(fix.latitude, fix.longitude),
            11.0,
          ),
        );
      }
      if (_isTabVisible) {
        _startPeriodicGps();
      }
    } catch (e) {
      if (!mounted) return;
      _ui.value = _ui.value.copyWith(
        locating: false,
        gpsBanner: 'Could not read GPS: $e',
      );
    }
  }

  void _startPeriodicGps() {
    if (_gpsTimer != null ||
        _ui.value.gpsStatus != LocationAccessStatus.granted) {
      return;
    }
    _gpsTimer = Timer.periodic(const Duration(seconds: 20), (_) async {
      if (!mounted ||
          !_isTabVisible ||
          _ui.value.gpsStatus != LocationAccessStatus.granted) {
        return;
      }
      try {
        final fix = await widget.locationService.getCurrentPosition();
        if (!mounted) return;
        _ui.value = _ui.value.copyWith(
          myLocation: fix,
          gpsBanner: 'GPS active (±${fix.accuracyMeters.toStringAsFixed(0)}m)',
        );
        await _syncPlayerMarker();
      } catch (_) {}
    });
  }

  void _stopPeriodicGps() {
    _gpsTimer?.cancel();
    _gpsTimer = null;
  }

  Future<void> _onMapCreated(MapLibreMapController controller) async {
    _mapController = controller;
    _mapCreatedCount++;
    _logPerf('onMapCreated count=$_mapCreatedCount');
    controller.onSymbolTapped.add(_onSymbolTapped);
    _styleFallbackTimer?.cancel();
    _styleFallbackTimer = Timer(const Duration(seconds: 8), () {
      if (mounted && !_styleReady && _activeStyle != _fallbackMapStyle) {
        _logPerf(
          'style load timeout; switching to fallback=$_fallbackMapStyle',
        );
        setState(() => _activeStyle = _fallbackMapStyle);
      }
    });
  }

  int _zoomBucket(double z) {
    if (z <= 2.2) return 0;
    if (z <= 3.8) return 1;
    if (z < 5.5) return 2;
    if (z < 9.0) return 3;
    return 4;
  }

  void _onCameraIdle() {
    if (widget.mapBuilder != null || _mapController == null) return;
    final nextZoom = _mapController!.cameraPosition?.zoom ?? _currentZoom;
    final crossedBucket = _zoomBucket(nextZoom) != _zoomBucket(_currentZoom);
    _currentZoom = nextZoom;
    // Only re-query on pan when zoomed into bounding-box mode (>= 3.8) or when
    // crossing a clustering zoom threshold.
    if (!crossedBucket && nextZoom < 3.8) return;
    _cameraDebounce?.cancel();
    _cameraDebounce = Timer(const Duration(milliseconds: 320), () {
      if (mounted) {
        unawaited(_loadSites());
      }
    });
  }

  static const String _pinImageId = 'anveshan-pin';
  static const String _clusterPinImageId = 'anveshan-pin-cluster';
  static Uint8List? _cachedPinBytes;
  static Uint8List? _cachedClusterPinBytes;
  bool _pinImagesRegistered = false;

  Future<Uint8List> _renderTeardropPinPng({required bool isCluster}) async {
    const double w = 64;
    const double h = 80;
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder, const ui.Rect.fromLTWH(0, 0, w, h));

    void drawPinPath(
      double dx,
      double dy,
      double scale,
      ui.Color fill,
      ui.Color stroke,
    ) {
      canvas.save();
      canvas.translate(dx, dy);
      canvas.scale(scale, scale);

      final path = ui.Path()
        ..moveTo(32, 74)
        ..cubicTo(24, 58, 10, 42, 10, 26)
        ..arcToPoint(
          const ui.Offset(54, 26),
          radius: const ui.Radius.circular(22),
          clockwise: true,
        )
        ..cubicTo(54, 42, 40, 58, 32, 74)
        ..close();

      canvas.drawPath(
        path,
        ui.Paint()
          ..color = fill
          ..style = ui.PaintingStyle.fill
          ..isAntiAlias = true,
      );
      canvas.drawPath(
        path,
        ui.Paint()
          ..color = stroke
          ..style = ui.PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..isAntiAlias = true,
      );
      canvas.drawCircle(
        const ui.Offset(32, 26),
        7.5,
        ui.Paint()
          ..color = const ui.Color(0xFFFFFFFF)
          ..style = ui.PaintingStyle.fill
          ..isAntiAlias = true,
      );
      canvas.restore();
    }

    if (isCluster) {
      // Subtle layered secondary pin behind to visually signal grouped locations without numbers.
      drawPinPath(
        9,
        2,
        0.88,
        const ui.Color(0xCC42B7FF),
        const ui.Color(0xFF043F85),
      );
      drawPinPath(
        -2,
        0,
        1.0,
        const ui.Color(0xFF087EFF),
        const ui.Color(0xFF043F85),
      );
    } else {
      drawPinPath(
        0,
        0,
        1.0,
        const ui.Color(0xFF087EFF),
        const ui.Color(0xFF043F85),
      );
    }

    final picture = recorder.endRecording();
    final image = await picture.toImage(w.toInt(), h.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData!.buffer.asUint8List();
  }

  Future<void> _registerPinImages(MapLibreMapController controller) async {
    if (_pinImagesRegistered) return;
    try {
      _cachedPinBytes ??= await _renderTeardropPinPng(isCluster: false);
      _cachedClusterPinBytes ??= await _renderTeardropPinPng(isCluster: true);
      await controller.addImage(_pinImageId, _cachedPinBytes!);
      await controller.addImage(_clusterPinImageId, _cachedClusterPinBytes!);
      _pinImagesRegistered = true;
    } catch (_) {}
  }

  Future<void> _onStyleLoaded() async {
    _styleFallbackTimer?.cancel();
    _styleReady = true;
    _pinImagesRegistered = false;
    _symbolBySiteId.clear();
    _siteBySymbolId.clear();
    _clusterSymbols.clear();
    _clusterBySymbolId.clear();
    _clusterCircles.clear();
    _syncedSiteCoords.clear();
    _lastSyncedSiteSignature = '';
    _playerCircle = null;
    _styleLoadedCount++;
    _logPerf('onStyleLoaded count=$_styleLoadedCount style=${_mapStyle.name}');
    if (_styleLoading && mounted) {
      setState(() => _styleLoading = false);
    }
    if (_ui.value.mapError != null) {
      _ui.value = _ui.value.copyWith(clearMapError: true);
    }
    if (_mapController != null) {
      await _registerPinImages(_mapController!);
    }
    await _syncMapAnnotations();
    await _syncPlayerMarker();
  }

  Future<void> _syncMapAnnotations() async {
    final controller = _mapController;
    if (controller == null || !_styleReady) return;
    final clusters = _ui.value.clusters;
    final sites = _ui.value.filteredAllSites;
    final selectedId = _ui.value.selectedSiteId;
    final signature = clusters.isNotEmpty
        ? 'C:${clusters.map((c) => '${c.latitude.toStringAsFixed(2)}:${c.longitude.toStringAsFixed(2)}:${c.count}').join('|')}'
        : 'S:${selectedId ?? -1}:${sites.map((s) => '${s.id}:${s.latitude}:${s.longitude}').join('|')}';
    if (signature == _lastSyncedSiteSignature) {
      return;
    }
    if (_syncingAnnotations) {
      _pendingAnnotationSync = true;
      return;
    }
    _syncingAnnotations = true;
    _annotationSyncCount++;
    _logPerf(
      'annotationSync count=$_annotationSyncCount clusters=${clusters.length} sites=${sites.length}',
    );
    try {
      if (clusters.isNotEmpty) {
        if (_symbolBySiteId.isNotEmpty) {
          await controller.removeSymbols(_symbolBySiteId.values.toList());
          _symbolBySiteId.clear();
          _siteBySymbolId.clear();
          _syncedSiteCoords.clear();
        }
        if (_clusterCircles.isNotEmpty) {
          await controller.removeCircles(_clusterCircles);
          _clusterCircles.clear();
        }
        if (_clusterSymbols.isNotEmpty) {
          await controller.removeSymbols(_clusterSymbols);
          _clusterSymbols.clear();
          _clusterBySymbolId.clear();
        }

        final symOpts = <SymbolOptions>[];
        for (final c in clusters) {
          final point = LatLng(c.latitude, c.longitude);
          final isSingle = c.count == 1;
          symOpts.add(
            SymbolOptions(
              geometry: point,
              iconImage: isSingle ? _pinImageId : _clusterPinImageId,
              iconSize: isSingle
                  ? 0.58
                  : c.count >= 50
                  ? 0.72
                  : 0.64,
              iconAnchor: 'bottom',
            ),
          );
        }
        if (symOpts.isNotEmpty) {
          final addedSyms = await controller.addSymbols(symOpts);
          for (var i = 0; i < addedSyms.length && i < clusters.length; i++) {
            _clusterSymbols.add(addedSyms[i]);
            _clusterBySymbolId[addedSyms[i].id] = clusters[i];
          }
        }
        _lastSyncedSiteSignature = signature;
        return;
      }

      if (_clusterCircles.isNotEmpty) {
        await controller.removeCircles(_clusterCircles);
        _clusterCircles.clear();
      }
      if (_clusterSymbols.isNotEmpty) {
        await controller.removeSymbols(_clusterSymbols);
        _clusterSymbols.clear();
        _clusterBySymbolId.clear();
      }

      final incomingById = <int, HeritageSite>{
        for (final s in sites)
          if (s.id != null) s.id!: s,
      };

      // 1. Remove only symbols whose site IDs are no longer active.
      final removedIds = _symbolBySiteId.keys
          .where((id) => !incomingById.containsKey(id))
          .toList();
      if (removedIds.isNotEmpty) {
        final toRemove = <Symbol>[];
        for (final id in removedIds) {
          final sym = _symbolBySiteId.remove(id);
          _syncedSiteCoords.remove(id);
          if (sym != null) {
            _siteBySymbolId.remove(sym.id);
            toRemove.add(sym);
          }
        }
        if (toRemove.isNotEmpty) {
          await controller.removeSymbols(toRemove);
        }
      }

      // 2. Update existing symbols only if coordinates or name changed, and
      // collect brand-new sites for a single batched addSymbols call.
      final toAddSites = <HeritageSite>[];
      final toAddOptions = <SymbolOptions>[];
      for (final site in sites) {
        final id = site.id;
        if (id == null) continue;
        final existingSym = _symbolBySiteId[id];
        final prev = _syncedSiteCoords[id];
        if (existingSym == null || prev == null) {
          toAddSites.add(site);
          toAddOptions.add(
            SymbolOptions(
              geometry: LatLng(site.latitude, site.longitude),
              iconImage: _pinImageId,
              iconSize: site.id == selectedId ? 0.80 : 0.62,
              iconAnchor: 'bottom',
              textField: site.name,
              textSize: 11.5,
              textOffset: const Offset(0, 0.7),
              textColor: '#F4F7FC',
              textHaloColor: '#050A12',
              textHaloWidth: 1.2,
            ),
          );
        } else {
          final targetSize = site.id == selectedId ? 0.80 : 0.62;
          if (prev.lat != site.latitude ||
              prev.lon != site.longitude ||
              prev.name != site.name) {
            await controller.updateSymbol(
              existingSym,
              SymbolOptions(
                geometry: LatLng(site.latitude, site.longitude),
                iconSize: targetSize,
                textField: site.name,
              ),
            );
            _siteBySymbolId[existingSym.id] = site;
            _syncedSiteCoords[id] = (
              lat: site.latitude,
              lon: site.longitude,
              name: site.name,
            );
          } else if (existingSym.options.iconSize != targetSize) {
            await controller.updateSymbol(
              existingSym,
              SymbolOptions(iconSize: targetSize),
            );
          }
        }
      }

      if (toAddOptions.isNotEmpty) {
        final added = await controller.addSymbols(toAddOptions);
        for (var i = 0; i < added.length && i < toAddSites.length; i++) {
          final site = toAddSites[i];
          final sym = added[i];
          _siteBySymbolId[sym.id] = site;
          _symbolBySiteId[site.id!] = sym;
          _syncedSiteCoords[site.id!] = (
            lat: site.latitude,
            lon: site.longitude,
            name: site.name,
          );
        }
      }
      _lastSyncedSiteSignature = signature;
    } catch (e) {
      if (mounted) {
        _ui.value = _ui.value.copyWith(mapError: 'Map annotation error: $e');
      }
    } finally {
      _syncingAnnotations = false;
      if (_pendingAnnotationSync && mounted) {
        _pendingAnnotationSync = false;
        unawaited(_syncMapAnnotations());
      }
    }
  }

  Future<void> _syncPlayerMarker() async {
    final controller = _mapController;
    final loc = _ui.value.myLocation;
    if (controller == null || !_styleReady || loc == null) return;
    final prev = _lastRenderedPlayerFix;
    if (_playerCircle != null && prev != null) {
      final moved = calculateDistanceMeters(
        prev.latitude,
        prev.longitude,
        loc.latitude,
        loc.longitude,
      );
      if (moved < 1.0) return;
    }
    final point = LatLng(loc.latitude, loc.longitude);
    if (_playerCircle != null) {
      await controller.updateCircle(
        _playerCircle!,
        CircleOptions(geometry: point),
      );
    } else {
      _playerCircle = await controller.addCircle(
        CircleOptions(
          geometry: point,
          circleRadius: 8.0,
          circleColor: '#5D9CE0',
          circleStrokeColor: '#FFFFFF',
          circleStrokeWidth: 2.5,
        ),
      );
    }
    _lastRenderedPlayerFix = loc;
  }

  void _onSymbolTapped(Symbol symbol) {
    final cluster = _clusterBySymbolId[symbol.id];
    if (cluster != null) {
      if (cluster.count == 1 && cluster.singleSiteId != null) {
        final match = _ui.value.allSites
            .where((s) => s.id == cluster.singleSiteId)
            .firstOrNull;
        if (match != null) {
          _ui.value = _ui.value.copyWith(selectedSiteId: match.id);
          _openSiteDetail(match);
          return;
        }
      }
      _mapController?.animateCamera(
        CameraUpdate.newLatLngZoom(
          LatLng(cluster.latitude, cluster.longitude),
          (_currentZoom + 2.4).clamp(2.0, 12.0),
        ),
      );
      return;
    }
    final site = _siteBySymbolId[symbol.id];
    if (site != null) {
      _ui.value = _ui.value.copyWith(selectedSiteId: site.id);
      _openSiteDetail(site);
    }
  }

  void _openSiteDetail(HeritageSite site) {
    final dist = _distanceFor(site);
    Navigator.of(context).push(
      AnveshanPageRoute<void>(
        builder: (_) => HeritageDetailScreen(
          service: widget.service,
          site: site,
          distanceMeters: dist,
          onOpenChallenges: widget.onOpenSiteChallenges == null
              ? null
              : () {
                  Navigator.of(context).pop();
                  widget.onOpenSiteChallenges!(site);
                },
        ),
      ),
    );
  }

  double? _distanceFor(HeritageSite site) {
    final loc = _ui.value.myLocation;
    if (loc == null || !hasValidCoordinates(site)) return null;
    return calculateDistanceMeters(
      loc.latitude,
      loc.longitude,
      site.latitude,
      site.longitude,
    );
  }

  String _radiusLabel(double r) {
    if (r.isInfinite) return 'All';
    return '${(r / 1000).toStringAsFixed(0)} km';
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (widget.mapBuilder != null)
          ValueListenableBuilder<_ExploreUiState>(
            valueListenable: _ui,
            builder: (context, state, _) => widget.mapBuilder!(
              context,
              state.allSites,
              state.myLocation,
              _openSiteDetail,
            ),
          )
        else if (_activeStyle == null)
          const ColoredBox(
            color: AnveshanTheme.surface,
            child: AnveshanLoadingView(message: 'Loading world map...'),
          )
        else
          _ExploreMapSurface(
            key: _mapSurfaceKey,
            styleString: _activeStyle!,
            initialCameraPosition: const CameraPosition(
              target: _defaultCenter,
              zoom: _defaultZoom,
            ),
            onMapCreated: _onMapCreated,
            onStyleLoadedCallback: _onStyleLoaded,
            onCameraIdle: _onCameraIdle,
          ),

        // Dynamic overlays isolated from the MapLibre PlatformView.
        ValueListenableBuilder<_ExploreUiState>(
          valueListenable: _ui,
          builder: (context, state, _) {
            final visible = state.visibleSites;
            final topInset = MediaQuery.paddingOf(context).top;
            final bottomDockReserve = MediaQuery.paddingOf(context).bottom + 92;
            return Stack(
              children: [
                // Compact floating header, search field, and category chips
                Positioned(
                  top: topInset + 8,
                  left: 14,
                  right: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AnveshanTheme.bgSecondary,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: AnveshanTheme.border),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: AnveshanTheme.primaryBlue,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(
                                      Icons.explore_rounded,
                                      color: AnveshanTheme.textPrimary,
                                      size: 18,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  const Flexible(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'KAALQUEST',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: AnveshanTheme.textPrimary,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.4,
                                          ),
                                        ),
                                        Text(
                                          'Explore • Learn • Discover',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: AnveshanTheme.textSecondary,
                                            fontSize: 10.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (widget.onOpenProfile != null) ...[
                            const SizedBox(width: 8),
                            _MapControlButton(
                              icon: Icons.person_outline_rounded,
                              tooltip: 'Profile',
                              onPressed: widget.onOpenProfile!,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 8),
                      AnveshanSearchField(
                        controller: _searchController,
                        hintText:
                            'Search world heritage, country, or UNESCO ID...',
                        hasText: state.searchQuery.isNotEmpty,
                        onChanged: (val) {
                          _ui.value = _ui.value.copyWith(searchQuery: val);
                          if (widget.mapBuilder != null) {
                            _syncMapAnnotations();
                          } else {
                            _searchDebounce?.cancel();
                            _searchDebounce = Timer(
                              const Duration(milliseconds: 280),
                              () {
                                if (mounted) unawaited(_loadSites());
                              },
                            );
                          }
                        },
                        onClear: () {
                          _searchController.clear();
                          _ui.value = _ui.value.copyWith(searchQuery: '');
                          if (widget.mapBuilder != null) {
                            _syncMapAnnotations();
                          } else {
                            unawaited(_loadSites());
                          }
                        },
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 34,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: AnveshanCategoryChip(
                                label: 'All',
                                selected:
                                    state.selectedCategory == null &&
                                    state.selectedUnescoCategory == null &&
                                    state.selectedDistrict == null &&
                                    state.selectedCountry == null &&
                                    !state.nearbyOnly,
                                onTap: () {
                                  _ui.value = _ui.value.copyWith(
                                    clearCategory: true,
                                    clearUnescoCategory: true,
                                    clearDistrict: true,
                                    clearCountry: true,
                                    nearbyOnly: false,
                                  );
                                  unawaited(_loadSites());
                                },
                              ),
                            ),
                            for (final u in const [
                              'Cultural',
                              'Natural',
                              'Mixed',
                            ])
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: AnveshanCategoryChip(
                                  label: u,
                                  selected: state.selectedUnescoCategory == u,
                                  onTap: () {
                                    _ui.value =
                                        state.selectedUnescoCategory == u
                                        ? _ui.value.copyWith(
                                            clearUnescoCategory: true,
                                          )
                                        : _ui.value.copyWith(
                                            selectedUnescoCategory: u,
                                            nearbyOnly: false,
                                          );
                                    unawaited(_loadSites());
                                  },
                                ),
                              ),
                            Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: AnveshanCategoryChip(
                                label: 'Nearby',
                                selected: state.nearbyOnly,
                                onTap: () async {
                                  if (!state.nearbyOnly &&
                                      state.myLocation == null) {
                                    await _initGps(centerMap: true);
                                  }
                                  _ui.value = _ui.value.copyWith(
                                    nearbyOnly: !state.nearbyOnly,
                                  );
                                  unawaited(_loadSites());
                                },
                              ),
                            ),
                            if (_countries.isNotEmpty)
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: AnveshanCategoryChip(
                                  label: state.selectedCountry ?? 'Country',
                                  selected: state.selectedCountry != null,
                                  onTap: () async {
                                    final picked =
                                        await showModalBottomSheet<String?>(
                                          context: context,
                                          builder: (ctx) => ListView(
                                            padding: const EdgeInsets.all(16),
                                            children: [
                                              const Text(
                                                'Filter by Country',
                                                style: TextStyle(
                                                  fontSize: 17,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(height: 8),
                                              ListTile(
                                                title: const Text(
                                                  'All Countries',
                                                ),
                                                onTap: () =>
                                                    Navigator.of(ctx).pop(''),
                                              ),
                                              for (final c in _countries)
                                                ListTile(
                                                  title: Text(c),
                                                  trailing:
                                                      state.selectedCountry == c
                                                      ? const Icon(
                                                          Icons.check,
                                                          color: AnveshanTheme
                                                              .primaryBlue,
                                                        )
                                                      : null,
                                                  onTap: () =>
                                                      Navigator.of(ctx).pop(c),
                                                ),
                                            ],
                                          ),
                                        );
                                    if (picked == null) return;
                                    _ui.value = picked.isEmpty
                                        ? _ui.value.copyWith(clearCountry: true)
                                        : _ui.value.copyWith(
                                            selectedCountry: picked,
                                            nearbyOnly: false,
                                          );
                                    unawaited(_loadSites());
                                  },
                                ),
                              ),
                            for (final c in const [
                              ('temple', 'Temples'),
                              ('fort', 'Forts'),
                              ('cave', 'Caves'),
                              ('monument', 'Monuments'),
                            ])
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: AnveshanCategoryChip(
                                  label: c.$2,
                                  selected: state.selectedCategory == c.$1,
                                  onTap: () {
                                    _ui.value = state.selectedCategory == c.$1
                                        ? _ui.value.copyWith(
                                            clearCategory: true,
                                          )
                                        : _ui.value.copyWith(
                                            selectedCategory: c.$1,
                                          );
                                    unawaited(_loadSites());
                                  },
                                ),
                              ),
                            for (final d in const [
                              'Nashik',
                              'Dhule',
                              'Ahilyanagar',
                              'Jalgaon',
                            ])
                              Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: AnveshanCategoryChip(
                                  label: d,
                                  selected: state.selectedDistrict == d,
                                  onTap: () {
                                    _ui.value = state.selectedDistrict == d
                                        ? _ui.value.copyWith(
                                            clearDistrict: true,
                                          )
                                        : _ui.value.copyWith(
                                            selectedDistrict: d,
                                          );
                                    unawaited(_loadSites());
                                  },
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (state.gpsBanner != null) ...[
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.only(right: 54),
                          child: _MapBanner(
                            icon: state.myLocation != null
                                ? Icons.gps_fixed
                                : Icons.gps_off,
                            color: state.myLocation != null
                                ? AnveshanTheme.success
                                : AnveshanTheme.secondaryBlue,
                            text: state.gpsBanner!,
                            actionLabel:
                                state.gpsStatus ==
                                    LocationAccessStatus.deniedForever
                                ? 'Settings'
                                : state.gpsStatus ==
                                      LocationAccessStatus.serviceDisabled
                                ? 'Enable'
                                : null,
                            onAction:
                                state.gpsStatus ==
                                    LocationAccessStatus.deniedForever
                                ? widget.locationService.openAppSettings
                                : state.gpsStatus ==
                                      LocationAccessStatus.serviceDisabled
                                ? widget.locationService.openLocationSettings
                                : null,
                          ),
                        ),
                      ],
                      if (state.mapError != null) ...[
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.only(right: 54),
                          child: _MapBanner(
                            icon: Icons.wifi_off,
                            color: AnveshanTheme.danger,
                            text: state.mapError!,
                            actionLabel: 'Dismiss',
                            onAction: () async {
                              _ui.value = _ui.value.copyWith(
                                clearMapError: true,
                              );
                            },
                          ),
                        ),
                      ],
                      if (state.invalidSites.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Padding(
                          padding: const EdgeInsets.only(right: 54),
                          child: _MapBanner(
                            icon: Icons.warning_amber,
                            color: AnveshanTheme.danger,
                            text:
                                '${state.invalidSites.length} site(s) skipped due to invalid coordinates.',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Right-hand floating map controls + compact style switcher
                Positioned(
                  top: topInset + 156,
                  right: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _CompactMapStyleSwitcher(
                        activeStyle: _mapStyle,
                        expanded: _styleMenuOpen,
                        loading: _styleLoading,
                        onToggleMenu: () =>
                            setState(() => _styleMenuOpen = !_styleMenuOpen),
                        onSelectStyle: _selectMapStyle,
                      ),
                      const SizedBox(height: 8),
                      _MapControlButton(
                        icon: state.locating
                            ? Icons.hourglass_top
                            : Icons.my_location_rounded,
                        tooltip: 'Center on my GPS',
                        onPressed: () => _initGps(centerMap: true),
                      ),
                      const SizedBox(height: 8),
                      _MapControlButton(
                        icon: Icons.add,
                        tooltip: 'Zoom in',
                        onPressed: () => _mapController?.animateCamera(
                          CameraUpdate.zoomIn(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _MapControlButton(
                        icon: Icons.remove,
                        tooltip: 'Zoom out',
                        onPressed: () => _mapController?.animateCamera(
                          CameraUpdate.zoomOut(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _MapControlButton(
                        icon: Icons.refresh_rounded,
                        tooltip: 'Refresh heritage sites',
                        onPressed: _loadSites,
                      ),
                    ],
                  ),
                ),

                // Visible provider attribution pill
                Positioned(
                  left: 14,
                  top: topInset + 156,
                  child: IgnorePointer(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AnveshanTheme.bgSecondary.withValues(
                          alpha: 0.82,
                        ),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AnveshanTheme.border),
                      ),
                      child: Text(
                        MapStyleLoader.attributionFor(_mapStyle),
                        style: const TextStyle(
                          color: AnveshanTheme.textMuted,
                          fontSize: 9.5,
                        ),
                      ),
                    ),
                  ),
                ),

                // Draggable bottom panel with MANDATORY VERTICAL heritage site list
                DraggableScrollableSheet(
                  controller: _sheetController,
                  initialChildSize: 0.36,
                  minChildSize: 0.18,
                  maxChildSize: 0.78,
                  snap: true,
                  snapSizes: const [0.18, 0.36, 0.78],
                  builder: (context, scrollController) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: AnveshanTheme.bgSecondary,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                        border: Border(
                          top: BorderSide(color: AnveshanTheme.border),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0x88000000),
                            blurRadius: 20,
                            offset: Offset(0, -6),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          const SizedBox(height: 10),
                          Container(
                            width: 40,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AnveshanTheme.border,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 12, 6),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      const Flexible(
                                        child: Text(
                                          'Nearby Heritage Sites',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: AnveshanTheme.textPrimary,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      StatusBadge(
                                        label: '${visible.length}',
                                        color: AnveshanTheme.primaryBlue,
                                      ),
                                    ],
                                  ),
                                ),
                                if (state.myLocation != null)
                                  DropdownButton<double>(
                                    value: state.selectedRadiusMeters,
                                    dropdownColor:
                                        AnveshanTheme.surfaceElevated,
                                    underline: const SizedBox.shrink(),
                                    style: const TextStyle(
                                      color: AnveshanTheme.secondaryBlue,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    items: _radiusOptions
                                        .map(
                                          (r) => DropdownMenuItem<double>(
                                            value: r,
                                            child: Text(_radiusLabel(r)),
                                          ),
                                        )
                                        .toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        _ui.value = _ui.value.copyWith(
                                          selectedRadiusMeters: val,
                                        );
                                      }
                                    },
                                  ),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    minimumSize: const Size(0, 36),
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  onPressed: () {
                                    if (!_sheetController.isAttached) return;
                                    final target = _sheetController.size > 0.55
                                        ? 0.36
                                        : 0.78;
                                    _sheetController.animateTo(
                                      target,
                                      duration: const Duration(
                                        milliseconds: 240,
                                      ),
                                      curve: Curves.easeOut,
                                    );
                                  },
                                  child: const Text(
                                    'View all',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: state.loadingSites
                                ? ListView(
                                    controller: scrollController,
                                    padding: EdgeInsets.only(
                                      bottom: bottomDockReserve,
                                    ),
                                    children: const [
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 6,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Loading heritage sites...',
                                              style: TextStyle(
                                                color:
                                                    AnveshanTheme.textSecondary,
                                                fontSize: 12,
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            AnveshanSkeletonCard(height: 76),
                                            SizedBox(height: 10),
                                            AnveshanSkeletonCard(height: 76),
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : state.sitesError != null
                                ? ListView(
                                    controller: scrollController,
                                    padding: EdgeInsets.only(
                                      bottom: bottomDockReserve,
                                    ),
                                    children: [
                                      AnveshanErrorView(
                                        message: state.sitesError!,
                                        onRetry: _loadSites,
                                      ),
                                    ],
                                  )
                                : visible.isEmpty
                                ? ListView(
                                    controller: scrollController,
                                    padding: EdgeInsets.only(
                                      bottom: bottomDockReserve,
                                    ),
                                    children: [
                                      AnveshanEmptyView(
                                        icon: Icons.location_searching,
                                        title: state.myLocation != null
                                            ? 'No sites within ${_radiusLabel(state.selectedRadiusMeters)}'
                                            : 'No matching heritage sites',
                                        message: state.myLocation != null
                                            ? 'Increase the search radius or clear filters to discover more sites.'
                                            : 'Try clearing your search or category filter.',
                                        actionLabel: 'Show All',
                                        onAction: () {
                                          _searchController.clear();
                                          _ui.value = _ui.value.copyWith(
                                            selectedRadiusMeters:
                                                double.infinity,
                                            clearCategory: true,
                                            clearUnescoCategory: true,
                                            clearCountry: true,
                                            clearDistrict: true,
                                            nearbyOnly: false,
                                            searchQuery: '',
                                          );
                                          unawaited(_loadSites());
                                        },
                                      ),
                                    ],
                                  )
                                : ListView.separated(
                                    controller: scrollController,
                                    padding: EdgeInsets.fromLTRB(
                                      14,
                                      4,
                                      14,
                                      bottomDockReserve,
                                    ),
                                    itemCount: visible.length,
                                    separatorBuilder: (_, _) =>
                                        const SizedBox(height: 10),
                                    itemBuilder: (context, i) {
                                      final entry = visible[i];
                                      final s = entry.site;
                                      return AnveshanHeritageRowCard(
                                        site: s,
                                        distanceMeters: entry.distanceMeters,
                                        selected: s.id == state.selectedSiteId,
                                        onTap: () {
                                          _ui.value = _ui.value.copyWith(
                                            selectedSiteId: s.id,
                                          );
                                          _mapController?.animateCamera(
                                            CameraUpdate.newLatLngZoom(
                                              LatLng(
                                                s.latitude,
                                                s.longitude,
                                              ),
                                              8.0,
                                            ),
                                          );
                                          _openSiteDetail(s);
                                        },
                                      );
                                    },
                                  ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _MapControlButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _MapControlButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return AnveshanPressable(
      onTap: onPressed,
      pressedScale: 0.92,
      child: Material(
        color: AnveshanTheme.bgSecondary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: AnveshanTheme.border),
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: AnveshanTheme.secondaryBlue, size: 20),
          tooltip: tooltip,
        ),
      ),
    );
  }
}

class _MapBanner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final String? actionLabel;
  final Future<void> Function()? onAction;

  const _MapBanner({
    required this.icon,
    required this.color,
    required this.text,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AnveshanTheme.surface.withValues(alpha: 0.94),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: color.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        child: Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 12,
                  color: AnveshanTheme.parchment,
                ),
              ),
            ),
            if (actionLabel != null && onAction != null)
              TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 28),
                ),
                child: Text(
                  actionLabel!,
                  style: TextStyle(color: color, fontSize: 12),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Isolated stateful wrapper for [MapLibreMap] using Android TextureView +
/// Hybrid Composition, disabled symbol fade transitions, and disabled annotation
/// drag listeners for smooth, flicker-free rendering.
class _ExploreMapSurface extends StatefulWidget {
  final String styleString;
  final CameraPosition initialCameraPosition;
  final void Function(MapLibreMapController controller) onMapCreated;
  final VoidCallback onStyleLoadedCallback;
  final VoidCallback? onCameraIdle;

  const _ExploreMapSurface({
    super.key,
    required this.styleString,
    required this.initialCameraPosition,
    required this.onMapCreated,
    required this.onStyleLoadedCallback,
    this.onCameraIdle,
  });

  @override
  State<_ExploreMapSurface> createState() => _ExploreMapSurfaceState();
}

class _ExploreMapSurfaceState extends State<_ExploreMapSurface> {
  @override
  Widget build(BuildContext context) {
    return MapLibreMap(
      styleString: widget.styleString,
      initialCameraPosition: widget.initialCameraPosition,
      onMapCreated: widget.onMapCreated,
      onStyleLoadedCallback: widget.onStyleLoadedCallback,
      onCameraIdle: widget.onCameraIdle,
      trackCameraPosition: true,
      androidView: const AndroidMapView(
        surface: AndroidMapSurface.textureView,
        composition: AndroidComposition.hybridComposition,
      ),
      symbolPlacementTransitionsEnabled: false,
      dragEnabled: false,
      foregroundLoadColor: AnveshanTheme.surface,
      myLocationEnabled: false,
      compassEnabled: true,
    );
  }
}

class _CompactMapStyleSwitcher extends StatelessWidget {
  final AnveshanMapStyle activeStyle;
  final bool expanded;
  final bool loading;
  final VoidCallback onToggleMenu;
  final ValueChanged<AnveshanMapStyle> onSelectStyle;

  const _CompactMapStyleSwitcher({
    required this.activeStyle,
    required this.expanded,
    required this.loading,
    required this.onToggleMenu,
    required this.onSelectStyle,
  });

  String _labelFor(AnveshanMapStyle style) =>
      style == AnveshanMapStyle.satellite ? 'Satellite' : 'Default';

  @override
  Widget build(BuildContext context) {
    final duration = AnveshanMotion.resolve(context, AnveshanMotion.micro);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnveshanPressable(
          onTap: onToggleMenu,
          pressedScale: 0.94,
          child: Material(
            key: const ValueKey('map-style-switcher-btn'),
            color: AnveshanTheme.bgSecondary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: expanded
                    ? AnveshanTheme.primaryBlue
                    : AnveshanTheme.border,
              ),
            ),
            elevation: 6,
            shadowColor: const Color(0x88000000),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: onToggleMenu,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _MapStyleThumbnail(style: activeStyle, size: 22),
                    const SizedBox(width: 6),
                    Text(
                      _labelFor(activeStyle),
                      style: const TextStyle(
                        color: AnveshanTheme.textPrimary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (loading) ...[
                      const SizedBox(width: 6),
                      const SizedBox(
                        width: 11,
                        height: 11,
                        child: CircularProgressIndicator(
                          strokeWidth: 1.8,
                          color: AnveshanTheme.primaryBlue,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedSwitcher(
          duration: duration,
          switchInCurve: AnveshanMotion.easeOut,
          child: !expanded
              ? const SizedBox.shrink()
              : Padding(
                  key: const ValueKey('map-style-selector-menu'),
                  padding: const EdgeInsets.only(top: 6),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AnveshanTheme.bgSecondary,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AnveshanTheme.border),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x99000000),
                          blurRadius: 14,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        for (final style in AnveshanMapStyle.values) ...[
                          if (style != AnveshanMapStyle.standard)
                            const SizedBox(width: 6),
                          _MapStyleOptionTile(
                            style: style,
                            label: _labelFor(style),
                            selected: activeStyle == style,
                            onTap: () => onSelectStyle(style),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _MapStyleOptionTile extends StatelessWidget {
  final AnveshanMapStyle style;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _MapStyleOptionTile({
    required this.style,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final duration = AnveshanMotion.resolve(context, AnveshanMotion.micro);
    return AnveshanPressable(
      onTap: onTap,
      pressedScale: 0.95,
      child: InkWell(
        key: ValueKey('map-style-option-${style.name}'),
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: AnimatedContainer(
          duration: duration,
          curve: AnveshanMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: selected
                ? AnveshanTheme.primaryBlue.withValues(alpha: 0.16)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected
                  ? AnveshanTheme.primaryBlue
                  : AnveshanTheme.border,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _MapStyleThumbnail(style: style, size: 38),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: selected
                      ? AnveshanTheme.secondaryBlue
                      : AnveshanTheme.textSecondary,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MapStyleThumbnail extends StatelessWidget {
  final AnveshanMapStyle style;
  final double size;

  const _MapStyleThumbnail({required this.style, required this.size});

  @override
  Widget build(BuildContext context) {
    final isSatellite = style == AnveshanMapStyle.satellite;
    return ClipRRect(
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: isSatellite
              ? const Color(0xFF173B2B)
              : const Color(0xFF07111E),
          border: Border.all(color: Colors.white12),
          borderRadius: BorderRadius.circular(7),
        ),
        child: CustomPaint(
          painter: _MapThumbPainter(isSatellite: isSatellite),
        ),
      ),
    );
  }
}

class _MapThumbPainter extends CustomPainter {
  final bool isSatellite;
  const _MapThumbPainter({required this.isSatellite});

  @override
  void paint(Canvas canvas, Size size) {
    if (isSatellite) {
      // Aerial terrain + ocean patches
      canvas.drawRect(
        Rect.fromLTWH(0, size.height * 0.55, size.width, size.height * 0.45),
        Paint()..color = const Color(0xFF0B2C4A),
      );
      canvas.drawOval(
        Rect.fromLTWH(
          size.width * 0.15,
          size.height * 0.15,
          size.width * 0.55,
          size.height * 0.45,
        ),
        Paint()..color = const Color(0xFF28593F),
      );
      canvas.drawLine(
        Offset(size.width * 0.1, size.height * 0.35),
        Offset(size.width * 0.9, size.height * 0.65),
        Paint()
          ..color = Colors.white54
          ..strokeWidth = 1.1,
      );
    } else {
      // Dark navy ocean + subtle road grid
      final gridPaint = Paint()
        ..color = const Color(0xFF1E3756)
        ..strokeWidth = 1.2;
      canvas.drawLine(
        Offset(0, size.height * 0.35),
        Offset(size.width, size.height * 0.55),
        gridPaint,
      );
      canvas.drawLine(
        Offset(size.width * 0.45, 0),
        Offset(size.width * 0.35, size.height),
        gridPaint,
      );
    }
    // Ocean-blue pin dot
    canvas.drawCircle(
      Offset(size.width * 0.62, size.height * 0.42),
      size.width * 0.13,
      Paint()..color = const Color(0xFF087EFF),
    );
    canvas.drawCircle(
      Offset(size.width * 0.62, size.height * 0.42),
      size.width * 0.05,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant _MapThumbPainter oldDelegate) =>
      oldDelegate.isSatellite != isSatellite;
}
