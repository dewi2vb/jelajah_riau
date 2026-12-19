import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../theme/tema.dart';
import 'daftar_screen.dart';
import 'favorit_screen.dart';
import 'peta_screen.dart';
import 'profil_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.email});

  final String email;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final halaman = [
      const DaftarScreen(),
      const PetaScreen(),
      FavoritScreen(onJelajah: () => setState(() => _tab = 0)),
      ProfilScreen(email: widget.email),
    ];
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;
          final navigasiAtas = kIsWeb && lebar >= 600 || lebar >= 900;
          if (navigasiAtas) {
            return Column(
              children: [
                _AppBarNavigasi(
                  selectedIndex: _tab,
                  email: widget.email,
                  onSelected: (index) => setState(() => _tab = index),
                ),
                Expanded(
                  child: IndexedStack(index: _tab, children: halaman),
                ),
              ],
            );
          }
          return Column(
            children: [
              Expanded(
                child: IndexedStack(index: _tab, children: halaman),
              ),
              SafeArea(
                top: false,
                minimum: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                child: _AnimatedBottomNavigation(
                  selectedIndex: _tab,
                  onSelected: (index) => setState(() => _tab = index),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AnimatedBottomNavigation extends StatelessWidget {
  const _AnimatedBottomNavigation({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (Icons.explore_outlined, 'Beranda'),
    (Icons.map_outlined, 'Peta'),
    (Icons.favorite_border_rounded, 'Favorit'),
    (Icons.account_circle_outlined, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final itemWidth = constraints.maxWidth / _items.length;
          final center = itemWidth * (selectedIndex + 0.5);
          final warnaLatar = Theme.of(context).scaffoldBackgroundColor;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 14,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(23),
                    border: Border.all(color: Warna.border),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x1A173661),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                ),
              ),
              for (var index = 0; index < _items.length; index++)
                Positioned(
                  left: itemWidth * index,
                  top: 14,
                  bottom: 0,
                  width: itemWidth,
                  child: Semantics(
                    button: true,
                    selected: selectedIndex == index,
                    label: _items[index].$2,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onSelected(index),
                      child: Tooltip(
                        message: _items[index].$2,
                        child: Center(
                          child: Icon(
                            _items[index].$1,
                            size: 19,
                            color: selectedIndex == index
                                ? Colors.transparent
                                : Warna.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeInOutCubic,
                left: center - 27,
                top: 0,
                width: 54,
                height: 54,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: warnaLatar,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeInOutCubic,
                left: center - 22,
                top: 5,
                width: 44,
                height: 44,
                child: IgnorePointer(
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    decoration: BoxDecoration(
                      color: Warna.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Warna.primary.withValues(alpha: 0.24),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      _items[selectedIndex].$1,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _AppBarNavigasi extends StatelessWidget {
  const _AppBarNavigasi({
    required this.selectedIndex,
    required this.email,
    required this.onSelected,
  });

  final int selectedIndex;
  final String email;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.explore_rounded, 'Beranda'),
      (Icons.map_rounded, 'Peta'),
      (Icons.favorite_rounded, 'Favorit'),
      (Icons.account_circle_rounded, 'Profil'),
    ];
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Warna.border)),
        boxShadow: [
          BoxShadow(
            color: Color(0x0A173361),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: Warna.gradasi,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.explore_rounded,
                color: Warna.songket,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Jelajah Riau',
                style: TextStyle(
                  color: Warna.navy,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            for (var i = 0; i < items.length; i++)
              Padding(
                padding: const EdgeInsets.only(left: 6),
                child: InkWell(
                  onTap: () => onSelected(i),
                  borderRadius: BorderRadius.circular(14),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: selectedIndex == i
                          ? const Color(0xFFEAF2FF)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          items[i].$1,
                          size: 20,
                          color: selectedIndex == i
                              ? Warna.primary
                              : Warna.muted,
                        ),
                        const SizedBox(width: 7),
                        Text(
                          items[i].$2,
                          style: TextStyle(
                            color: selectedIndex == i
                                ? Warna.navy
                                : Warna.muted,
                            fontSize: 13,
                            fontWeight: selectedIndex == i
                                ? FontWeight.w800
                                : FontWeight.w600,
                          ),
                        ),
                      ],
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
