// ignore_for_file: deprecated_member_use
import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/material.dart';

import '../theme/anveshan_theme.dart';
import '../utils/geo_helpers.dart';
import 'anveshan_transitions.dart';

/// Flat dark-navy card with subtle ocean-blue highlight option.
class AnveshanCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final bool highlight;
  final Color? backgroundColor;

  const AnveshanCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.highlight = false,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: BorderSide(
        color: highlight
            ? AnveshanTheme.primaryBlue.withOpacity(0.7)
            : AnveshanTheme.border,
        width: highlight ? 1.3 : 1,
      ),
    );
    final card = Material(
      color: backgroundColor ?? AnveshanTheme.cardBg,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
    if (onTap == null) return card;
    return AnveshanPressable(
      onTap: onTap,
      pressedScale: 0.985,
      child: card,
    );
  }
}

/// Preserved alias so existing screens seamlessly adopt the Ocean Blue card.
class GoldCard extends AnveshanCard {
  const GoldCard({
    super.key,
    required super.child,
    super.onTap,
    super.padding = const EdgeInsets.all(16),
    super.highlight = false,
  });
}

/// Rounded dark-navy search field with clear button.
class AnveshanSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;
  final bool hasText;

  const AnveshanSearchField({
    super.key,
    this.controller,
    this.onChanged,
    this.onClear,
    this.hintText = 'Search heritage sites...',
    this.hasText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AnveshanTheme.bgSecondary,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AnveshanTheme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: const TextStyle(color: AnveshanTheme.textPrimary, fontSize: 14),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: AnveshanTheme.textMuted,
            fontSize: 14,
          ),
          prefixIcon: const Icon(
            Icons.search_rounded,
            color: AnveshanTheme.textSecondary,
            size: 20,
          ),
          suffixIcon: hasText
              ? IconButton(
                  icon: const Icon(
                    Icons.close_rounded,
                    color: AnveshanTheme.textSecondary,
                    size: 18,
                  ),
                  onPressed: onClear,
                  tooltip: 'Clear search',
                )
              : null,
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}

/// Compact ocean-blue category filter pill.
class AnveshanCategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const AnveshanCategoryChip({
    super.key,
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
      child: AnimatedContainer(
        duration: duration,
        curve: AnveshanMotion.easeOut,
        decoration: BoxDecoration(
          color: selected
              ? AnveshanTheme.primaryBlue
              : AnveshanTheme.bgSecondary,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? AnveshanTheme.primaryBlue : AnveshanTheme.border,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              child: AnimatedDefaultTextStyle(
                duration: duration,
                curve: AnveshanMotion.easeOut,
                style: TextStyle(
                  color: selected
                      ? AnveshanTheme.textPrimary
                      : AnveshanTheme.textSecondary,
                  fontSize: 12,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
                child: Text(label),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Vertical heritage site row card (Apple Maps-inspired).
class AnveshanHeritageRowCard extends StatelessWidget {
  final HeritageSite site;
  final double? distanceMeters;
  final bool selected;
  final VoidCallback onTap;

  const AnveshanHeritageRowCard({
    super.key,
    required this.site,
    this.distanceMeters,
    this.selected = false,
    required this.onTap,
  });

  IconData _categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'fort':
        return Icons.castle_rounded;
      case 'temple':
        return Icons.temple_hindu_rounded;
      case 'cave':
        return Icons.terrain_rounded;
      case 'museum':
        return Icons.museum_rounded;
      case 'archaeological_site':
        return Icons.layers_rounded;
      default:
        return Icons.account_balance_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      if (site.city.isNotEmpty) site.city,
      if (site.district != null &&
          site.district!.isNotEmpty &&
          site.district!.toLowerCase() != site.city.toLowerCase())
        site.district!,
      if (site.state.isNotEmpty &&
          site.state.toLowerCase() != site.city.toLowerCase() &&
          site.state.toLowerCase() != site.country.toLowerCase())
        site.state,
      if (site.country.isNotEmpty &&
          site.country.toLowerCase() != site.city.toLowerCase())
        site.country,
    ];
    final locationLabel = parts.join(', ');

    final hasDistance = distanceMeters != null && distanceMeters! >= 0;
    final iconPlaceholder = Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: selected
            ? AnveshanTheme.primaryBlue.withOpacity(0.18)
            : AnveshanTheme.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected
              ? AnveshanTheme.primaryBlue.withOpacity(0.5)
              : AnveshanTheme.border,
        ),
      ),
      child: Icon(
        _categoryIcon(site.category),
        color: selected
            ? AnveshanTheme.secondaryBlue
            : AnveshanTheme.primaryBlue,
        size: 26,
      ),
    );

    final imageUrl = site.externalImageUrl;
    final leading = (imageUrl != null && imageUrl.isNotEmpty)
        ? ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 56,
              height: 56,
              cacheWidth: 112,
              cacheHeight: 112,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => iconPlaceholder,
            ),
          )
        : iconPlaceholder;

    return AnveshanCard(
      onTap: onTap,
      highlight: selected,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          leading,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  site.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AnveshanTheme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  locationLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AnveshanTheme.secondaryBlue,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  site.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AnveshanTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(
                Icons.chevron_right_rounded,
                color: AnveshanTheme.textMuted,
                size: 20,
              ),
              if (hasDistance) ...[
                const SizedBox(height: 4),
                Text(
                  formatDistance(distanceMeters!),
                  style: const TextStyle(
                    color: AnveshanTheme.textSecondary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Compact pill badge for statuses, ranks, and challenge types.
class StatusBadge extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withOpacity(0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Consistent section heading with optional trailing action.
class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (subtitle != null)
                Text(
                  subtitle!.toUpperCase(),
                  style: const TextStyle(
                    color: AnveshanTheme.secondaryBlue,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// Reusable XP progress indicator bar.
class AnveshanXpBar extends StatelessWidget {
  final double progress;
  final double height;

  const AnveshanXpBar({super.key, required this.progress, this.height = 8});

  @override
  Widget build(BuildContext context) {
    final target = progress.clamp(0.0, 1.0);
    if (AnveshanMotion.reducedMotion(context)) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: LinearProgressIndicator(
          value: target,
          minHeight: height,
          backgroundColor: AnveshanTheme.surfaceElevated,
          valueColor: const AlwaysStoppedAnimation(AnveshanTheme.primaryBlue),
        ),
      );
    }
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: target),
      duration: const Duration(milliseconds: 380),
      curve: AnveshanMotion.easeOut,
      builder: (context, animatedValue, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: animatedValue,
            minHeight: height,
            backgroundColor: AnveshanTheme.surfaceElevated,
            valueColor: const AlwaysStoppedAnimation(AnveshanTheme.primaryBlue),
          ),
        );
      },
    );
  }
}

/// Standard loading indicator.
class AnveshanLoadingView extends StatelessWidget {
  final String message;

  const AnveshanLoadingView({super.key, this.message = 'Loading...'});

  @override
  Widget build(BuildContext context) {
    return AnveshanFadeSlideIn(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(color: AnveshanTheme.primaryBlue),
              const SizedBox(height: 16),
              Text(message, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}

/// Standard empty state with icon and optional retry/action button.
class AnveshanEmptyView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  const AnveshanEmptyView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 42, color: AnveshanTheme.secondaryBlue),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Standard error state with retry action.
class AnveshanErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const AnveshanErrorView({super.key, required this.message, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              size: 40,
              color: AnveshanTheme.danger,
            ),
            const SizedBox(height: 12),
            Text(
              'Unable to load data',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Consistent ocean-blue confirmation dialog.
Future<bool> showAnveshanConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  String confirmLabel = 'Confirm',
  bool destructive = false,
}) async {
  final res = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          style: destructive
              ? ElevatedButton.styleFrom(backgroundColor: AnveshanTheme.danger)
              : null,
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return res ?? false;
}
