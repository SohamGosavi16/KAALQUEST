// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import 'anveshan_widgets.dart';

/// Displays Mapillary street-level imagery (interactive pan/zoom when
/// panoramic) or a clearly labeled Wikimedia Commons monument photograph
/// fallback. Never scrapes, caches locally, or exposes target coordinates.
class StreetViewPanorama extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final url = imageUrl?.trim();
    if (url == null || url.isEmpty) {
      return const _FallbackView(
        title: 'Street-level imagery unavailable',
        subtitle:
            'No Mapillary panorama or Wikimedia Commons photograph is available for this site yet. Use the monument choices and map below.',
      );
    }

    final isWikimedia = imagerySource == 'wikimedia';
    final isUnesco = imagerySource == 'unesco';
    final sourceLabel = isWikimedia
        ? 'Wikimedia Commons Photograph (Not a 360° panorama)'
        : isUnesco
        ? 'UNESCO World Heritage Photograph'
        : isPanoramic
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
              maxScale: isPanoramic ? 4.5 : 3.0,
              child: Image.network(
                url,
                fit: BoxFit.cover,
                cacheWidth: 1080,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return const Center(
                    child: CircularProgressIndicator(color: AnveshanTheme.gold),
                  );
                },
                errorBuilder: (context, error, stackTrace) => const _FallbackView(
                  title: 'Unable to load imagery',
                  subtitle:
                      'Check network connectivity. You can still submit your monument and map guess.',
                ),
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
                  icon: isPanoramic ? Icons.threesixty : Icons.photo_outlined,
                ),
              ),
            ),
            if (attribution != null && attribution!.isNotEmpty)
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
                      imageryDate != null
                          ? '$attribution • $imageryDate'
                          : attribution!,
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

  const _FallbackView({required this.title, required this.subtitle});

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
            ],
          ),
        ),
      ),
    );
  }
}
