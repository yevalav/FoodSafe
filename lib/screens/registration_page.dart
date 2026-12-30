import 'package:flutter/material.dart';

import 'home_page.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController otherAllergyController = TextEditingController();

  final List<String> allergies = [
    'Erdnüsse',
    'Schalenfrüchte',
    'Milch / Laktose',
    'Ei',
    'Gluten',
    'Soja',
    'Fisch',
    'Krebstiere',
    'Sellerie',
    'Senf',
    'Sesam',
    'Sulfite',
    'Weitere (selbst eingeben)',
  ];

  final Set<String> selectedAllergies = {};

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    otherAllergyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // FoodSafe-Logo
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  color: const Color(0xFF21845F),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.shield_outlined,
                  color: Colors.white,
                  size: 55,
                ),
              ),

              const SizedBox(height: 20),

              IconButton(
                onPressed: () {
                  Navigator.maybePop(context);
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: Color(0xFF124C3B),
                  size: 32,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'REGISTRIERUNG',
                style: TextStyle(
                  fontSize: 16,
                  letterSpacing: 4,
                  color: Color(0xFF444F49),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Konto erstellen',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF124C3B),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Erstelle dein Profil, damit wir dir passende '
                'Produktempfehlungen geben können.',
                style: TextStyle(fontSize: 18, color: Color(0xFF626B66)),
              ),

              const SizedBox(height: 35),

              const Text(
                'Dein Name',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF124C3B),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Vor- und Nachname',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Benutzername',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF124C3B),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: usernameController,
                decoration: InputDecoration(
                  hintText: 'Wähle einen Benutzernamen',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 35),

              const Text(
                'Allergien auswählen',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF124C3B),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Wähle alle Allergien aus, die auf dich zutreffen.',
                style: TextStyle(fontSize: 15, color: Color(0xFF626B66)),
              ),

              const SizedBox(height: 15),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: allergies.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.8,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 5,
                ),
                itemBuilder: (context, index) {
                  final allergy = allergies[index];

                  return CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(
                      horizontal: -3,
                      vertical: -3,
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    title: Text(
                      allergy,
                      style: const TextStyle(
                        fontSize: 50,
                        color: Color(0xFF124C3B),
                      ),
                    ),
                    value: selectedAllergies.contains(allergy),
                    activeColor: const Color(0xFF21845F),
                    onChanged: (bool? value) {
                      setState(() {
                        if (value == true) {
                          selectedAllergies.add(allergy);
                        } else {
                          selectedAllergies.remove(allergy);
                        }
                      });
                    },
                  );
                },
              ),

              if (selectedAllergies.contains('Weitere (selbst eingeben)'))
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: TextField(
                    controller: otherAllergyController,
                    decoration: InputDecoration(
                      hintText: 'Weitere Allergien eingeben',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();

                    if (name.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Bitte gib deinen Namen ein.'),
                        ),
                      );
                      return;
                    }

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(name: name),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF21845F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Konto erstellen',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
