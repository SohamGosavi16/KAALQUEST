import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import 'anveshan_widgets.dart';

/// Displays Mapillary street-level imagery (interactive pan/zoom when
/// panoramic) or a clearly labeled Wikimedia Commons / UNESCO monument
/// photograph fallback.
///
/// On **Android / native**: loads directly with a descriptive `User-Agent`
/// header for Wikimedia/UNESCO hosts.
/// On **Flutter Web**: never sends forbidden browser `User-Agent` headers;
/// routes hosts without CORS headers (`whc.unesco.org`) through the secure
/// Serverpod `/image-proxy` endpoint, and allows falling back to the proxy on
/// retry if a direct CDN fetch fails.
class StreetViewPanorama extends StatefulWidget {
  final String? imageUrl;
  final String? imagerySource;
  final String? attribution;
  final bool isPanoramic;
  final String? imageryDate;

  const StreetViewPanorama({
    super.key,
    required this.imageUrl,
    this.imagerySource,
    this.attribution,
    this.isPanoramic = false,
    this.imageryDate,
  });

  @override
  State<StreetViewPanorama> createState() => _StreetViewPanoramaState();
}

class _StreetViewPanoramaState extends State<StreetViewPanorama> {
  static const Map<String, String> _wikimediaHeaders = {
    'User-Agent':
        'KaalQuestHeritageApp/1.0 (https://kaalquest.serverpod.space; heritage-education)',
  };

  static const String _prodProxyBase =
      'https://kaalquest.serverpod.space/image-proxy';

  int _retryCount = 0;
  bool _forceProxyOnWeb = false;

  @override
  void didUpdateWidget(covariant StreetViewPanorama oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _retryCount = 0;
      _forceProxyOnWeb = false;
    }
  }

  /// Never send custom `User-Agent` headers on Flutter Web: browsers forbid
  /// setting `User-Agent` in Fetch/XHR and sending it triggers CORS preflight.
  Map<String, String>? _headersForUrl(String url) {
    if (kIsWeb) return null;
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    if (host.endsWith('wikimedia.org') || host.endsWith('unesco.org')) {
      return _wikimediaHeaders;
    }
    return null;
  }

  bool _requiresWebProxy(String url) {
    if (!kIsWeb) return false;
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    return host == 'whc.unesco.org';
  }

  bool _isProxyEligible(String url) {
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    return host == 'whc.unesco.org' ||
        host == 'upload.wikimedia.org' ||
        host.endsWith('.fbcdn.net') ||
        host.endsWith('.mapillary.com');
  }

  String _resolveWebProxyBase() {
    final base = Uri.base;
    if (base.host == 'kaalquest.serverpod.space') {
      return '${base.origin}/image-proxy';
    }
    if (kReleaseMode) {
      return _prodProxyBase;
    }
    if (base.host == 'localhost' || base.host == '127.0.0.1') {
      return 'http://${base.host}:8082/image-proxy';
    }
    return _prodProxyBase;
  }

  String _effectiveUrl(String rawUrl) {
    if (kIsWeb &&
        (_requiresWebProxy(rawUrl) ||
            (_forceProxyOnWeb && _isProxyEligible(rawUrl)))) {
      final proxyBase = _resolveWebProxyBase();
      return '$proxyBase?url=${Uri.encodeQueryComponent(rawUrl)}';
    }
    return rawUrl;
  }

  String _safeHost(String url) {
    final parsed = Uri.tryParse(url);
    return (parsed != null && parsed.host.isNotEmpty) ? parsed.host : 'invalid';
  }

  void _retryLoad(String rawUrl, String effectiveUrl) {
    final headers = _headersForUrl(effectiveUrl);
    PaintingBinding.instance.imageCache.evict(
      ResizeImage.resizeIfNeeded(
        1080,
        null,
        NetworkImage(effectiveUrl, headers: headers),
      ),
    );
    if (mounted) {
      setState(() {
        if (kIsWeb && !_forceProxyOnWeb && _isProxyEligible(rawUrl)) {
          _forceProxyOnWeb = true;
        }
        _retryCount++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final rawUrl = widget.imageUrl?.trim();
    if (rawUrl == null || rawUrl.isEmpty) {
      return const _FallbackView(
        title: 'Street-level imagery unavailable',
        subtitle:
            'No Mapillary panorama or verified monument photograph is available for this site yet. Use the monument choices and map below.',
      );
    }

    final effectiveUrl = _effectiveUrl(rawUrl);
    final isWikimedia = widget.imagerySource == 'wikimedia';
    final isUnesco = widget.imagerySource == 'unesco';
    final sourceLabel = isWikimedia
        ? 'Wikimedia Commons Photograph (Not a 360° panorama)'
        : isUnesco
        ? 'UNESCO World Heritage Photograph'
        : widget.isPanoramic
        ? 'Mapillary 360° Street-Level Panorama'
        : 'Mapillary Street-Level Photo';

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Container(
        color: AnveshanTheme.surfaceElevated,
        child: Stack(
          fit: StackFit.expand,
          children: [
            InteractiveViewer(
              minScale: 1.0,
              maxScale: widget.isPanoramic ? 4.5 : 3.0,
              child: Image.network(
                effectiveUrl,
                key: ValueKey('$_retryCount:$effectiveUrl'),
                headers: _headersForUrl(effectiveUrl),
                fit: BoxFit.cover,
                cacheWidth: 1080,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(color: AnveshanTheme.gold),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  debugPrint(
                    'StreetViewPanorama load failed '
                    '(platform=${kIsWeb ? 'web' : 'native'}, '
                    'source=${widget.imagerySource ?? 'unknown'}, '
                    'proxied=${effectiveUrl != rawUrl}, '
                    'host=${_safeHost(rawUrl)}, '
                    'error=${error.runtimeType}, '
                    'retry=$_retryCount)',
                  );
                  return _FallbackView(
                    title: 'Unable to load imagery',
                    subtitle:
                        'Check network connectivity. You can still submit your monument and map guess.',
                    onRetry: () => _retryLoad(rawUrl, effectiveUrl),
                    reserveOverlaySpace:
                        widget.attribution != null &&
                        widget.attribution!.isNotEmpty,
                  );
                },
              ),
            ),
            Positioned(
              left: 10,
              top: 10,
              right: 10,
              child: Align(
                alignment: Alignment.topLeft,
                child: StatusBadge(
                  label: sourceLabel,
                  color: isWikimedia
                      ? AnveshanTheme.goldBright
                      : AnveshanTheme.info,
                  icon: widget.isPanoramic
                      ? Icons.threesixty
                      : Icons.photo_outlined,
                ),
              ),
            ),
            if (widget.attribution != null && widget.attribution!.isNotEmpty)
              Positioned(
                left: 10,
                bottom: 10,
                right: 10,
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: AnveshanTheme.bgSecondary.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AnveshanTheme.border),
                    ),
                    child: Text(
                      widget.imageryDate != null
                          ? '${widget.attribution} • ${widget.imageryDate}'
                          : widget.attribution!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      style: const TextStyle(
                        color: AnveshanTheme.textPrimary,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _FallbackView extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onRetry;
  final bool reserveOverlaySpace;

  const _FallbackView({
    required this.title,
    required this.subtitle,
    this.onRetry,
    this.reserveOverlaySpace = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AnveshanTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AnveshanTheme.border),
      ),
      padding: EdgeInsets.fromLTRB(
        14,
        reserveOverlaySpace ? 34 : 12,
        14,
        reserveOverlaySpace ? 34 : 12,
      ),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.streetview,
                    size: 20,
                    color: AnveshanTheme.goldDim,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 4),
                TextButton.icon(
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                    minimumSize: const Size(0, 30),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 2,
                    ),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: onRetry,
                  icon: const Icon(
                    Icons.refresh,
                    size: 16,
                    color: AnveshanTheme.gold,
                  ),
                  label: const Text(
                    'Retry',
                    style: TextStyle(color: AnveshanTheme.gold),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
