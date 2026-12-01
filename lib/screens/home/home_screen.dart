import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/auth_service.dart';
import '../../services/firestore_service.dart';
import '../brushing/brushing_session_screen.dart';
import '../history/history_screen.dart';
import '../profile/child_profile_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    final firestoreService = FirestoreService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('HappyBee'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'Historial',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HistoryScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () => authService.logout(),
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: firestoreService.getChildrenStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final childrenDocs = snapshot.data?.docs ?? [];

          // Estado vacío si aún no existe perfil infantil
          if (childrenDocs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/brand/logo/2021- Round Logo 02.png',
                      height: 130,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.child_care,
                        size: 90,
                        color: AppColors.goldenHoney,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      '¡Aún no has creado el perfil del niño/a!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Configura su nombre y edad para personalizar la rutina de cepillado.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ChildProfileScreen(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Crear Perfil Infantil'),
                    ),
                  ],
                ),
              ),
            );
          }

          final childDoc = childrenDocs.first;
          final childData = childDoc.data();
          final childName = childData['name'] ?? 'Pequeño/a';
          final age = childData['age'] ?? 6;
          final ageGroup = childData['ageGroup'] ?? '6-8';

          return Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: AppColors.beeYellow, width: 2),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: const CircleAvatar(
                      radius: 28,
                      backgroundColor: AppColors.beeYellow,
                      child: Icon(Icons.face, color: AppColors.darkBrown, size: 32),
                    ),
                    title: Text(
                      childName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    subtitle: Text('$age años • Etapa $ageGroup años'),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: AppColors.darkBrown),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChildProfileScreen(
                              childId: childDoc.id,
                              initialName: childName,
                              initialAge: age,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const Spacer(),
                Image.asset(
                  'assets/brand/logo/Happy Bee Logo_Transparent (3).png',
                  height: 150,
                  errorBuilder: (_, __, ___) => const Icon(
                    Icons.emoji_nature,
                    size: 110,
                    color: AppColors.goldenHoney,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  '¿Listo para brillar?',
                  style: TextStyle(
                    fontFamily: 'Heatwood',
                    fontSize: 30,
                    color: AppColors.darkBrown,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BrushingSessionScreen(
                            childId: childDoc.id,
                            childName: childName,
                            ageGroup: ageGroup,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.play_circle_fill, size: 28),
                    label: const Text(
                      'Comenzar Cepillado',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.darkBrown,
                      side: const BorderSide(color: AppColors.darkBrown, width: 1.5),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistoryScreen()),
                      );
                    },
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Ver Historial y Calendario'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

