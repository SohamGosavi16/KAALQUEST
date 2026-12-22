// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import 'anveshan_widgets.dart';

/// Displays Mapillary street-level imagery (interactive pan/zoom when
/// panoramic) or a clearly labeled Wikimedia Commons / UNESCO monument
/// photograph fallback. Never scrapes, caches persistently, or exposes
/// target coordinates or secret tokens.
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
        'KaalQuestHeritageApp/1.0 (https://kaalquest.local; heritage-education)',
  };

  int _retryCount = 0;

  @override
  void didUpdateWidget(covariant StreetViewPanorama oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.imageUrl != widget.imageUrl) {
      _retryCount = 0;
    }
  }

  Map<String, String>? _headersForUrl(String url) {
    final host = Uri.tryParse(url)?.host.toLowerCase() ?? '';
    if (host.endsWith('wikimedia.org') || host.endsWith('unesco.org')) {
      return _wikimediaHeaders;
    }
    return null;
  }

  String _safeHost(String url) {
    final parsed = Uri.tryParse(url);
    return (parsed != null && parsed.host.isNotEmpty) ? parsed.host : 'invalid';
  }

  void _retryLoad(String url) {
    final headers = _headersForUrl(url);
    PaintingBinding.instance.imageCache.evict(
      ResizeImage.resizeIfNeeded(
        1080,
        null,
        NetworkImage(url, headers: headers),
      ),
    );
    if (mounted) {
      setState(() => _retryCount++);
    }
  }

  @override
  Widget build(BuildContext context) {
    final url = widget.imageUrl?.trim();
    if (url == null || url.isEmpty) {
      return const _FallbackView(
        title: 'Street-level imagery unavailable',
        subtitle:
            'No Mapillary panorama or verified monument photograph is available for this site yet. Use the monument choices and map below.',
      );
    }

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
                url,
                key: ValueKey('$_retryCount:$url'),
                headers: _headersForUrl(url),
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
                    '(source=${widget.imagerySource ?? 'unknown'}, '
                    'host=${_safeHost(url)}, '
                    'error=${error.runtimeType}, '
                    'retry=$_retryCount)',
                  );
                  return _FallbackView(
                    title: 'Unable to load imagery',
                    subtitle:
                        'Check network connectivity. You can still submit your monument and map guess.',
                    onRetry: () => _retryLoad(url),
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

  const _FallbackView({
    required this.title,
    required this.subtitle,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AnveshanTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AnveshanTheme.border),
      ),
      padding: const EdgeInsets.all(16),
      child: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.streetview,
                size: 40,
                color: AnveshanTheme.goldDim,
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
              if (onRetry != null) ...[
                const SizedBox(height: 10),
                TextButton.icon(
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh, color: AnveshanTheme.gold),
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
