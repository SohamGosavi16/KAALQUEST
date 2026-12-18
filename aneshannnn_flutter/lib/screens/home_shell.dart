// ignore_for_file: deprecated_member_use
import 'package:aneshannnn_client/aneshannnn_client.dart';
import 'package:flutter/material.dart';

import '../services/anveshan_service.dart';
import '../theme/anveshan_theme.dart';
import '../widgets/anveshan_transitions.dart';
import 'challenges_screen.dart';
import 'expeditions_screen.dart';
import 'explore_screen.dart';
import 'profile_screen.dart';
import 'street_view_game_screen.dart';

/// Main authenticated navigation shell with Apple Maps-inspired floating capsule dock.
class HomeShell extends StatefulWidget {
  final Future<void> Function() onSignOut;

  const HomeShell({super.key, required this.onSignOut});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _service = const AnveshanService();
  final _tabIndexNotifier = ValueNotifier<int>(0);
  final Set<int> _visitedTabs = {0};
  int _selectedIndex = 0;
  HeritageSite? _selectedChallengeSite;
  late final Widget _exploreTab;

  @override
  void initState() {
    super.initState();
    _exploreTab = ExploreScreen(
      service: _service,
      onOpenSiteChallenges: _openSiteChallenges,
      onOpenProfile: () => _selectTab(3),
      activeTabNotifier: _tabIndexNotifier,
      tabIndex: 0,
    );
  }

  @override
  void dispose() {
    _tabIndexNotifier.dispose();
    super.dispose();
  }

  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
      _visitedTabs.add(index);
    });
    _tabIndexNotifier.value = index;
  }

  void _openSiteChallenges(HeritageSite site) {
    setState(() {
      _selectedChallengeSite = site;
      _selectedIndex = 1;
      _visitedTabs.add(1);
    });
    _tabIndexNotifier.value = 1;
  }

  void _openGeoGuessr() {
    Navigator.of(context).push(
      AnveshanPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('Heritage GeoGuessr')),
          body: StreetViewGameScreen(service: _service),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final safeBottom = MediaQuery.paddingOf(context).bottom;
    final dockReserve = safeBottom + 88;

    return Scaffold(
      // Keep the root Scaffold fixed-height so keyboard open/close animations
      // never resize the MapLibre PlatformView inside IndexedStack.
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          IndexedStack(
            index: _selectedIndex,
            children: [
              _AnimatedTabSlot(
                active: _selectedIndex == 0,
                child: _exploreTab,
              ),
              _visitedTabs.contains(1)
                  ? _AnimatedTabSlot(
                      active: _selectedIndex == 1,
                      child: _KeyboardInsetPad(
                        bottomReserve: dockReserve,
                        child: ChallengesScreen(
                          service: _service,
                          initialSite: _selectedChallengeSite,
                          onOpenGeoGuessr: _openGeoGuessr,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              _visitedTabs.contains(2)
                  ? _AnimatedTabSlot(
                      active: _selectedIndex == 2,
                      child: _KeyboardInsetPad(
                        bottomReserve: dockReserve,
                        child: ExpeditionsScreen(service: _service),
                      ),
                    )
                  : const SizedBox.shrink(),
              _visitedTabs.contains(3)
                  ? _AnimatedTabSlot(
                      active: _selectedIndex == 3,
                      child: _KeyboardInsetPad(
                        bottomReserve: dockReserve,
                        child: ProfileScreen(
                          service: _service,
                          onSignOut: widget.onSignOut,
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: safeBottom + 12,
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: _FloatingCapsuleDock(
                  selectedIndex: _selectedIndex,
                  onSelect: _selectTab,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingCapsuleDock extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelect;

  const _FloatingCapsuleDock({
    required this.selectedIndex,
    required this.onSelect,
  });

  static const _items = [
    (
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore_rounded,
      label: 'Explore',
    ),
    (
      icon: Icons.flag_outlined,
      activeIcon: Icons.flag_rounded,
      label: 'Challenges',
    ),
    (
      icon: Icons.groups_outlined,
      activeIcon: Icons.groups_rounded,
      label: 'Expeditions',
    ),
    (
      icon: Icons.person_outline_rounded,
      activeIcon: Icons.person_rounded,
      label: 'Profile',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final duration = AnveshanMotion.resolve(context, AnveshanMotion.tabSwitch);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: AnveshanTheme.bgSecondary,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: AnveshanTheme.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x88000000),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / _items.length;
          return Stack(
            alignment: Alignment.centerLeft,
            children: [
              AnimatedPositioned(
                duration: duration,
                curve: AnveshanMotion.easeOut,
                left: selectedIndex * itemWidth,
                top: 0,
                bottom: 0,
                width: itemWidth,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AnveshanTheme.primaryBlue.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (var i = 0; i < _items.length; i++)
                    Expanded(
                      child: _DockItem(
                        icon: selectedIndex == i
                            ? _items[i].activeIcon
                            : _items[i].icon,
                        label: _items[i].label,
                        selected: selectedIndex == i,
                        onTap: () => onSelect(i),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AnimatedTabSlot extends StatelessWidget {
  final bool active;
  final Widget child;

  const _AnimatedTabSlot({
    required this.active,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final duration = AnveshanMotion.resolve(context, AnveshanMotion.tabSwitch);
    return AnimatedOpacity(
      opacity: active ? 1.0 : 0.0,
      duration: duration,
      curve: AnveshanMotion.easeOut,
      child: AnimatedSlide(
        offset: active ? Offset.zero : const Offset(0.02, 0),
        duration: duration,
        curve: AnveshanMotion.easeOut,
        child: child,
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DockItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final duration = AnveshanMotion.resolve(context, AnveshanMotion.micro);
    final color = selected
        ? AnveshanTheme.primaryBlue
        : AnveshanTheme.textMuted;
    return AnveshanPressable(
      onTap: onTap,
      pressedScale: 0.94,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedScale(
                  scale: selected ? 1.08 : 0.96,
                  duration: duration,
                  curve: AnveshanMotion.easeOut,
                  child: Icon(icon, size: 22, color: color),
                ),
                const SizedBox(height: 3),
                AnimatedDefaultTextStyle(
                  duration: duration,
                  curve: AnveshanMotion.easeOut,
                  style: TextStyle(
                    color: selected
                        ? AnveshanTheme.textPrimary
                        : AnveshanTheme.textMuted,
                    fontSize: 11,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Applies bottom keyboard inset padding locally to non-map tabs while keeping
/// the root [HomeShell] and MapLibre viewport size completely constant.
class _KeyboardInsetPad extends StatelessWidget {
  final Widget child;
  final double bottomReserve;

  const _KeyboardInsetPad({
    required this.child,
    required this.bottomReserve,
  });

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final pad = bottomInset > bottomReserve ? bottomInset : bottomReserve;
    return Padding(
      padding: EdgeInsets.only(bottom: pad),
      child: child,
    );
  }
}
