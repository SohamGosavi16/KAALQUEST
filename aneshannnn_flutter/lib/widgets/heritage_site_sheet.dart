import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import '../utils/geo_helpers.dart';
import 'anveshan_widgets.dart';

/// Bottom sheet displaying heritage site summary and actions when a marker is tapped.
class HeritageSiteSheet extends StatelessWidget {
  final HeritageSite site;
  final double? distanceMeters;
  final VoidCallback onViewChallenges;
  final VoidCallback onOpenDetails;

  const HeritageSiteSheet({
    super.key,
    required this.site,
    this.distanceMeters,
    required this.onViewChallenges,
    required this.onOpenDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AnveshanTheme.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        border: Border(top: BorderSide(color: AnveshanTheme.goldDim)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AnveshanTheme.border,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                StatusBadge(
                  label: site.category.toUpperCase(),
                  color: AnveshanTheme.goldBright,
                ),
                if (site.era != null && site.era!.isNotEmpty)
                  StatusBadge(label: site.era!, color: AnveshanTheme.info),
                if (distanceMeters != null)
                  StatusBadge(
                    label: formatDistance(distanceMeters!),
                    color: AnveshanTheme.success,
                    icon: Icons.near_me,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              site.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 2),
            Text(
              '${site.city}, ${site.state}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (site.description.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                site.description,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: onViewChallenges,
                    icon: const Icon(Icons.flag_outlined, size: 18),
                    label: const Text('Challenges'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onOpenDetails,
                    icon: const Icon(Icons.menu_book_outlined, size: 18),
                    label: const Text('Details'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
