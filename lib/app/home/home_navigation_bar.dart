import 'package:flutter/material.dart';
import 'package:syncara/app/app_theme.dart';

class HomeNavigationBar extends StatefulWidget {
  const HomeNavigationBar({super.key}) : _rail = false;

  const HomeNavigationBar.rail({super.key}) : _rail = true;

  static const int length = 2;
  final bool _rail;

  @override
  State<HomeNavigationBar> createState() => _HomeNavigationBarState();
}

class _HomeNavigationBarState extends State<HomeNavigationBar> {
  @override
  Widget build(BuildContext context) {
    if (widget._rail) return _sideRailBar();
    if (AppTheme.isDesktop) return const SizedBox();
    return _bottomNavBar();
  }

  Widget _sideRailBar() {
    return NavigationRail(
      minWidth: 82,
      groupAlignment: -0.8,
      useIndicator: true,
      selectedIndex: DefaultTabController.of(context).index,
      onDestinationSelected: (value) {
        setState(() => DefaultTabController.of(context).animateTo(value));
      },
      labelType: NavigationRailLabelType.selected,
      destinations: const [
        NavigationRailDestination(
          padding: EdgeInsets.symmetric(vertical: 6),
          icon: Icon(Icons.library_music_outlined),
          selectedIcon: Icon(Icons.library_music_rounded),
          label: Text('Library'),
        ),
        NavigationRailDestination(
          padding: EdgeInsets.symmetric(vertical: 6),
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: Text('More'),
        ),
      ],
    );
  }

  Widget _bottomNavBar() {
    return NavigationBar(
      selectedIndex: DefaultTabController.of(context).index,
      onDestinationSelected: (value) {
        setState(() => DefaultTabController.of(context).animateTo(value));
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.library_music_outlined),
          selectedIcon: Icon(Icons.library_music_rounded),
          label: 'Library',
        ),
        NavigationDestination(
          icon: Icon(Icons.grid_view_outlined),
          selectedIcon: Icon(Icons.grid_view_rounded),
          label: 'More',
        ),
      ],
    );
  }
}
