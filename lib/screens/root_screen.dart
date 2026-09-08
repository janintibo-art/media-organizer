import 'package:flutter/material.dart';

import '../main.dart';
import '../models/media_item.dart';
import '../services/library_controller.dart';
import 'discover_screen.dart';
import 'home_screen.dart';

/// Quatre onglets : ce que tu possèdes, réparti par nature, et le catalogue.
class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _index = 0;

  // Les écrans restent en vie : changer d'onglet ne relance ni le scan
  // ni le défilement.
  final List<Widget> _pages = const [
    HomeScreen(
      kind: MediaKind.movie,
      title: 'Films',
      subtitle: 'Ta collection de films',
    ),
    HomeScreen(
      kind: MediaKind.series,
      title: 'Séries',
      subtitle: 'Tes séries et feuilletons',
    ),
    HomeScreen(
      kidsOnly: true,
      title: 'Jeunesse',
      subtitle: 'Dessins animés et contenus tous publics',
    ),
    DiscoverScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: library,
      builder: (context, _) {
        return Scaffold(
          body: IndexedStack(index: _index, children: _pages),
          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Palette.line)),
            ),
            child: BottomNavigationBar(
              currentIndex: _index,
              onTap: (i) => setState(() => _index = i),
              backgroundColor: Palette.ink,
              selectedItemColor: Palette.shu,
              unselectedItemColor: Palette.muted,
              selectedFontSize: 11,
              unselectedFontSize: 11,
              type: BottomNavigationBarType.fixed,
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.movie_outlined),
                  activeIcon: const Icon(Icons.movie),
                  label: 'Films',
                  tooltip: '${library.countOf(MediaKind.movie)} films',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.live_tv_outlined),
                  activeIcon: const Icon(Icons.live_tv),
                  label: 'Séries',
                  tooltip: '${library.countOf(MediaKind.series)} séries',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.child_care_outlined),
                  activeIcon: const Icon(Icons.child_care),
                  label: 'Jeunesse',
                  tooltip: '${library.kidsCount} titres',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.explore_outlined),
                  activeIcon: Icon(Icons.explore),
                  label: 'Découvrir',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
