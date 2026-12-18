import 'package:aneshannnn_client/aneshannnn_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/anveshan_service.dart';
import '../theme/anveshan_theme.dart';
import '../utils/geo_helpers.dart';
import '../widgets/anveshan_transitions.dart';
import '../widgets/anveshan_widgets.dart';
import '../widgets/street_imagery_section.dart';

/// Displays heritage site details, Wikipedia/Wikidata historical overview,
/// verified facts, Wikimedia Commons photo gallery with per-image licenses,
/// Mapillary street-level imagery, nearby sites, and challenge navigation.
class HeritageDetailScreen extends StatefulWidget {
  final AnveshanService service;
  final HeritageSite site;
  final double? distanceMeters;
  final VoidCallback? onOpenChallenges;

  const HeritageDetailScreen({
    super.key,
    required this.service,
    required this.site,
    this.distanceMeters,
    this.onOpenChallenges,
  });

  @override
  State<HeritageDetailScreen> createState() => _HeritageDetailScreenState();
}

class _HeritageDetailScreenState extends State<HeritageDetailScreen> {
  bool _loading = true;
  String? _error;
  HeritageDetailBundle? _bundle;
  List<NearbyHeritageSite> _nearby = [];

  @override
  void initState() {
    super.initState();
    _loadBundle();
  }

  Future<void> _loadBundle({bool forceRefresh = false}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        widget.service.getHeritageDetailBundle(
          widget.site.id!,
          forceRefresh: forceRefresh,
        ),
        widget.service.findNearbySites(
          latitude: widget.site.latitude,
          longitude: widget.site.longitude,
          radiusMeters: 50000.0,
          limit: 6,
        ),
      ]);
      if (!mounted) return;
      final bundle = results[0] as HeritageDetailBundle;
      final nearby = (results[1] as List<NearbyHeritageSite>)
          .where((n) => n.site.id != widget.site.id)
          .take(4)
          .toList();
      setState(() {
        _bundle = bundle;
        _nearby = nearby;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _openExternalUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _openPhotoViewer(HeritageImage image) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: AnveshanTheme.obsidian,
        insetPadding: const EdgeInsets.all(12),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppBar(
                title: Text(
                  image.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
                height: 320,
                width: double.infinity,
                child: InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0,
                  child: Image.network(
                    image.originalUrl,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => Image.network(
                      image.thumbnailUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (image.description != null) ...[
                      Text(image.description!),
                      const SizedBox(height: 8),
                    ],
                    Text(
                      image.attributionText,
                      style: const TextStyle(
                        color: AnveshanTheme.goldBright,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () =>
                              _openExternalUrl(image.commonsPageUrl),
                          icon: const Icon(Icons.open_in_new, size: 15),
                          label: const Text('Commons Page'),
                        ),
                        if (image.licenseUrl != null)
                          OutlinedButton.icon(
                            onPressed: () =>
                                _openExternalUrl(image.licenseUrl!),
                            icon: const Icon(Icons.policy_outlined, size: 15),
                            label: Text(image.licenseName),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final site = _bundle?.site ?? widget.site;
    final enrichment = _bundle?.enrichment;
    final gallery = _bundle?.gallery ?? const <HeritageImage>[];
    final featured = gallery.isNotEmpty ? gallery.first : null;
    final facts = _bundle?.verifiedFacts ?? const <HistoricalFact>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(site.name),
        actions: [
          IconButton(
            onPressed: _loading ? null : () => _loadBundle(forceRefresh: true),
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh metadata',
          ),
        ],
      ),
      body: _loading && _bundle == null
          ? const AnveshanLoadingView(
              message: 'Loading heritage details, Wikipedia & Commons...',
            )
          : _error != null && _bundle == null
          ? AnveshanErrorView(
              message: _error!,
              onRetry: () => _loadBundle(),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 1. Featured Monument Photograph
                if (featured != null) ...[
                  GoldCard(
                    padding: EdgeInsets.zero,
                    onTap: () => _openPhotoViewer(featured),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 220,
                          width: double.infinity,
                          child: Image.network(
                            featured.thumbnailUrl,
                            fit: BoxFit.cover,
                            cacheWidth: 900,
                            errorBuilder: (_, _, _) => const Center(
                              child: Icon(
                                Icons.account_balance,
                                size: 48,
                                color: AnveshanTheme.goldDim,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  featured.attributionText,
                                  style: const TextStyle(
                                    color: AnveshanTheme.gold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.fullscreen,
                                size: 16,
                                color: AnveshanTheme.muted,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // 2 & 3. Monument Name, Location, Period, Category, UNESCO
                GoldCard(
                  highlight: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: [
                          StatusBadge(
                            label: site.category.toUpperCase(),
                            color: AnveshanTheme.goldBright,
                          ),
                          if (site.era != null && site.era!.isNotEmpty)
                            StatusBadge(
                              label: site.era!,
                              color: AnveshanTheme.info,
                            ),
                          if (enrichment?.unescoDesignation != null)
                            StatusBadge(
                              label: enrichment!.unescoDesignation!,
                              color: AnveshanTheme.success,
                              icon: Icons.verified,
                            ),
                          if (widget.distanceMeters != null)
                            StatusBadge(
                              label: formatDistance(widget.distanceMeters!),
                              color: AnveshanTheme.gold,
                              icon: Icons.near_me,
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        site.name,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${site.city}, ${site.state}, ${site.country}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (widget.onOpenChallenges != null) ...[
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: widget.onOpenChallenges,
                            icon: const Icon(Icons.flag_outlined),
                            label: const Text('Start Challenge'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // 4 & 6. Historical Overview + Wikipedia/Wikidata Source Links
                const SectionHeader(
                  subtitle: 'Wikipedia & Wikidata',
                  title: 'Historical Overview',
                ),
                const SizedBox(height: 10),
                GoldCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(enrichment?.summary ?? site.description),
                      if (enrichment?.constructionPeriod != null ||
                          enrichment?.architectOrBuilder != null ||
                          enrichment?.historicalEra != null) ...[
                        const SizedBox(height: 12),
                        if (enrichment?.constructionPeriod != null)
                          _MetaRow(
                            label: 'Construction',
                            value: enrichment!.constructionPeriod!,
                          ),
                        if (enrichment?.historicalEra != null)
                          _MetaRow(
                            label: 'Historical Era',
                            value: enrichment!.historicalEra!,
                          ),
                        if (enrichment?.architectOrBuilder != null)
                          _MetaRow(
                            label: 'Architect / Patron',
                            value: enrichment!.architectOrBuilder!,
                          ),
                      ],
                      if (enrichment?.wikipediaUrl != null ||
                          enrichment?.wikidataId != null) ...[
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (enrichment?.wikipediaUrl != null)
                              OutlinedButton.icon(
                                onPressed: () => _openExternalUrl(
                                  enrichment!.wikipediaUrl!,
                                ),
                                icon: const Icon(
                                  Icons.open_in_new,
                                  size: 15,
                                ),
                                label: const Text('Wikipedia Source'),
                              ),
                            if (enrichment?.wikidataId != null) ...[
                              () {
                                final wikidataId = enrichment!.wikidataId!;
                                return OutlinedButton.icon(
                                  onPressed: () => _openExternalUrl(
                                    'https://www.wikidata.org/wiki/$wikidataId',
                                  ),
                                  icon: const Icon(
                                    Icons.hub_outlined,
                                    size: 15,
                                  ),
                                  label: Text(wikidataId),
                                );
                              }(),
                            ],
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 5. Verified Historical Facts
                SectionHeader(
                  subtitle: 'Sourced & Verified',
                  title: 'Historical Facts (${facts.length})',
                ),
                const SizedBox(height: 10),
                if (facts.isEmpty)
                  const AnveshanEmptyView(
                    icon: Icons.history_edu,
                    title: 'No curated facts published yet',
                    message:
                        'Wikipedia & Wikidata metadata above provide verified reference context.',
                  )
                else
                  ...facts.map(
                    (fact) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GoldCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              fact.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 6),
                            Text(fact.content),
                            const SizedBox(height: 8),
                            Text(
                              'Source: ${fact.sourceTitle}',
                              style: const TextStyle(
                                color: AnveshanTheme.gold,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: 20),

                // 7. Wikimedia Commons Photo Gallery
                SectionHeader(
                  subtitle: 'Licensed Media',
                  title: 'Wikimedia Commons Gallery (${gallery.length})',
                ),
                const SizedBox(height: 10),
                if (gallery.isEmpty)
                  const AnveshanEmptyView(
                    icon: Icons.photo_library_outlined,
                    title: 'No Commons photos loaded',
                    message:
                        'Wikimedia Commons photographs will appear here when reachable.',
                  )
                else
                  SizedBox(
                    height: 215,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: gallery.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        final img = gallery[index];
                        return SizedBox(
                          width: 240,
                          child: GoldCard(
                            padding: EdgeInsets.zero,
                            onTap: () => _openPhotoViewer(img),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: SizedBox(
                                    width: double.infinity,
                                    child: Image.network(
                                      img.thumbnailUrl,
                                      fit: BoxFit.cover,
                                      cacheWidth: 360,
                                      errorBuilder: (_, _, _) => const Center(
                                        child: Icon(
                                          Icons.broken_image_outlined,
                                          color: AnveshanTheme.muted,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        img.attributionText,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AnveshanTheme.goldBright,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                const SizedBox(height: 20),

                // 8. Mapillary Street-Level Imagery
                const SectionHeader(
                  subtitle: 'Mapillary Graph API v4',
                  title: 'Street-Level Imagery',
                ),
                const SizedBox(height: 10),
                StreetImagerySection(
                  items: _bundle?.streetImagery ?? const <StreetImageryItem>[],
                  notice: _bundle?.streetImageryNotice,
                ),

                // 9. Nearby Heritage Locations
                if (_nearby.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const SectionHeader(
                    subtitle: 'Same Region',
                    title: 'Nearby Heritage Sites',
                  ),
                  const SizedBox(height: 10),
                  ..._nearby.map(
                    (n) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: GoldCard(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            AnveshanPageRoute<void>(
                              builder: (_) => HeritageDetailScreen(
                                service: widget.service,
                                site: n.site,
                                distanceMeters: n.distanceMeters,
                                onOpenChallenges: widget.onOpenChallenges,
                              ),
                            ),
                          );
                        },
                        child: Row(
                          children: [
                            const Icon(
                              Icons.account_balance,
                              color: AnveshanTheme.gold,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                '${n.site.name} (${n.site.city})',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                            StatusBadge(
                              label: formatDistance(n.distanceMeters),
                              color: AnveshanTheme.goldBright,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;

  const _MetaRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: AnveshanTheme.gold,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AnveshanTheme.parchment,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
