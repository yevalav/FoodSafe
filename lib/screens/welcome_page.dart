import 'package:flutter/material.dart';

import 'registration_page.dart';

const Color kGreen = Color(0xFF1E7A4F);
const Color kBackground = Color(0xFFF2F7F2);
const Color kTextDark = Color(0xFF14261C);
const Color kTextGrey = Color(0xFF55635B);

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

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
              width: 270,
              height: 270,
              decoration: const BoxDecoration(
                color: Color(0xFFDDEEDF),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 70,
            right: -30,
            child: Container(
              width: 120,
              height: 120,
              decoration: const BoxDecoration(
                color: Color(0xFFC5E0CC),
                shape: BoxShape.circle,
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: kGreen,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.verified_user_outlined,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'SAFEFOOD',
                    style: TextStyle(
                      fontSize: 12,
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                      color: kGreen,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Sicher essen.\nOhne Sorgen.',
                    style: TextStyle(
                      fontSize: 36,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      color: kTextDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Scanne Produkte und erfahre sofort, ob sie zu deinen '
                    'Allergien passen.',
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.4,
                      color: kTextGrey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _Bullet('Barcode scannen'),
                  const _Bullet('Eigenes Allergen-Profil'),
                  const _Bullet('Sichere Alternativen finden'),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const RegistrationPage();
                            },
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: const StadiumBorder(),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: const Text('Los geht\'s'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        // TODO: zum Login wechseln
                      },
                      child: const Text(
                        'Ich habe schon ein Konto',
                        style: TextStyle(
                          color: kGreen,
                          decoration: TextDecoration.underline,
                          decorationColor: kGreen,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: kGreen,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 15, color: kTextDark)),
        ],
      ),
    );
  }
}
