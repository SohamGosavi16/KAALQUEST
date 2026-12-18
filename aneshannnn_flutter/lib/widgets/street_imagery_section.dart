import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import 'anveshan_widgets.dart';

/// Reusable Mapillary street-level imagery section.
/// Supports interactive pan/zoom inspection, distinguishes 360-degree
/// panoramas from ordinary street-level photos, and displays an informative
/// empty state when Mapillary coverage or token is unavailable.
class StreetImagerySection extends StatelessWidget {
  final List<StreetImageryItem> items;
  final String? notice;

  const StreetImagerySection({
    super.key,
    required this.items,
    this.notice,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return GoldCard(
        child: Row(
          children: [
            const Icon(
              Icons.streetview,
              color: AnveshanTheme.goldDim,
              size: 28,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Street-Level Imagery Unavailable',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notice ??
                        'No Mapillary street-level imagery is available around this site. Explore the Wikimedia Commons photo gallery above.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = items[index];
          return SizedBox(
            width: 280,
            child: GoldCard(
              padding: EdgeInsets.zero,
              onTap: () => _openViewer(context, item),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    item.imageUrl,
                    fit: BoxFit.cover,
                    cacheWidth: 800,
                    errorBuilder: (_, _, _) => const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: AnveshanTheme.muted,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    top: 8,
                    child: StatusBadge(
                      label: item.isPanoramic
                          ? '360° PANORAMA'
                          : 'STREET PHOTO',
                      color: item.isPanoramic
                          ? AnveshanTheme.success
                          : AnveshanTheme.info,
                      icon: item.isPanoramic
                          ? Icons.threesixty
                          : Icons.photo_camera_outlined,
                    ),
                  ),
                  Positioned(
                    left: 8,
                    right: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AnveshanTheme.obsidian.withValues(alpha: 0.82),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.capturedAt != null
                            ? '${item.attributionText} • ${item.capturedAt}'
                            : item.attributionText,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AnveshanTheme.parchment,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openViewer(BuildContext context, StreetImageryItem item) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AnveshanTheme.obsidian,
        insetPadding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppBar(
              title: Text(
                item.isPanoramic
                    ? 'Mapillary 360° View'
                    : 'Mapillary Street Photo',
              ),
              automaticallyImplyLeading: false,
              actions: [
                IconButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            SizedBox(
              height: 360,
              width: double.infinity,
              child: InteractiveViewer(
                minScale: 1.0,
                maxScale: item.isPanoramic ? 5.0 : 3.0,
                child: Image.network(item.imageUrl, fit: BoxFit.contain),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                item.capturedAt != null
                    ? '${item.attributionText} • Captured ${item.capturedAt}'
                    : item.attributionText,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
