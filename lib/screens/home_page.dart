import 'package:flutter/material.dart';

import 'welcome_page.dart';

class HomeScreen extends StatelessWidget {
  final String name;

  const HomeScreen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: -90,
            right: -90,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                color: Color(0xFFDDEEDF),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 80,
            right: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: const BoxDecoration(
                color: Color(0xFFC5E0CC),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: kGreen,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'SAFEFOOD',
                    style: TextStyle(
                      fontSize: 14,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w600,
                      color: kTextGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    name.isEmpty ? 'Hallo!' : 'Hallo, $name!',
                    style: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: kTextDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Scanne ein Produkt .',
                    style: TextStyle(
                      fontSize: 18,
                      height: 1.3,
                      color: kTextGrey,
                    ),
                  ),
                  const SizedBox(height: 28),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Scanner öffnen
                      },
                      icon: const Icon(Icons.qr_code_scanner, size: 28),
                      label: const Text('Produkt scannen'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // TODO: Produktsuche öffnen
                      },
                      icon: const Icon(Icons.search),
                      label: const Text('Produkt suchen'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: kTextDark,
                        side: const BorderSide(color: Color(0xFFB9C7BE)),
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    children: [
                      Expanded(
                        child: _Kachel(
                          icon: Icons.person_outline,
                          text: 'Mein Profil',
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: _Kachel(
                          icon: Icons.favorite_border,
                          text: 'Favoriten',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Zuletzt gescannt',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: kTextDark,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // TODO: Verlauf öffnen
                        },
                        child: const Text(
                          'Alle anzeigen →',
                          style: TextStyle(
                            color: kGreen,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFDDE5DF)),
                    ),
                    child: const Column(
                      children: [
                        _ScanItem(
                          name: 'Joghurt Natur',
                          zeit: 'Vor 2 Stunden',
                          sicher: true,
                        ),
                        Divider(height: 1),
                        _ScanItem(
                          name: 'Schokokekse',
                          zeit: 'Gestern',
                          sicher: false,
                        ),
                        Divider(height: 1),
                        _ScanItem(
                          name: 'Müsliriegel',
                          zeit: 'Vor 2 Tagen',
                          sicher: true,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFDDEEDF),
        selectedIndex: 0,
        onDestinationSelected: (index) {},
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: kGreen),
            label: 'Start',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scannen',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Verlauf'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _Kachel extends StatelessWidget {
  final IconData icon;
  final String text;

  const _Kachel({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        color: const Color(0xFFDDEEDF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, size: 36, color: kGreen),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: kTextDark,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScanItem extends StatelessWidget {
  final String name;
  final String zeit;
  final bool sicher;

  const _ScanItem({
    required this.name,
    required this.zeit,
    required this.sicher,
  });

  @override
  Widget build(BuildContext context) {
    final Color farbe = sicher ? kGreen : const Color(0xFFD64545);
    final Color hintergrund = sicher
        ? const Color(0xFFDDEEDF)
        : const Color(0xFFFBDADA);

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: kBackground,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.fastfood_outlined, color: kGreen),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: kTextDark,
                  ),
                ),
                Text(
                  zeit,
                  style: const TextStyle(fontSize: 14, color: kTextGrey),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: hintergrund,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  sicher ? Icons.check : Icons.close,
                  size: 16,
                  color: farbe,
                ),
                const SizedBox(width: 4),
                Text(
                  sicher ? 'Kein Allergen erkannt' : 'Allergen erkannt',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: farbe,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
