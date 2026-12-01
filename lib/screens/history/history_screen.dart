import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../../services/firestore_service.dart';
import 'session_detail_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historial y Logros')),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirestoreService().getSessionsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'Error al cargar historial: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history, size: 72, color: AppColors.goldenHoney),
                    SizedBox(height: 16),
                    Text(
                      'Aún no hay cepillados registrados',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Completa una rutina y toma tu foto de evidencia para verla aquí.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          // Extraer días del mes actual que tienen al menos un cepillado
          final now = DateTime.now();
          final completedDays = <int>{};
          for (final doc in docs) {
            final ts = doc.data()['completedAt'] as Timestamp?;
            if (ts != null) {
              final dt = ts.toDate();
              if (dt.year == now.year && dt.month == now.month) {
                completedDays.add(dt.day);
              }
            }
          }

          final daysInMonth = DateUtils.getDaysInMonth(now.year, now.month);

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // Calendario visual mensual
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.beeYellow, width: 2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Días cumplidos — ${DateFormat('MMMM yyyy').format(now).toUpperCase()}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: daysInMonth,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 7,
                        mainAxisSpacing: 6,
                        crossAxisSpacing: 6,
                      ),
                      itemBuilder: (context, index) {
                        final day = index + 1;
                        final isCompleted = completedDays.contains(day);
                        return Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isCompleted
                                ? AppColors.mintFresh
                                : AppColors.softCream,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '$day',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: isCompleted
                                  ? Colors.white
                                  : AppColors.darkBrown,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Sesiones Registradas',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 10),
              ...docs.map((doc) {
                final data = doc.data();
                final ts = data['completedAt'] as Timestamp?;
                final dateStr = ts != null
                    ? DateFormat('dd/MM/yyyy HH:mm').format(ts.toDate())
                    : 'Reciente';
                final photoBase64 = data['photoBase64'] as String?;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ListTile(
                    leading: photoBase64 != null && photoBase64.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.memory(
                              base64Decode(photoBase64),
                              width: 50,
                              height: 50,
                              fit: BoxFit.cover,
                            ),
                          )
                        : const CircleAvatar(
                            backgroundColor: AppColors.beeYellow,
                            child: Icon(Icons.emoji_nature),
                          ),
                    title: Text(
                      '${data['childName'] ?? 'Niño/a'} • ${data['durationSeconds'] ?? 0}s',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(dateStr),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              SessionDetailScreen(sessionData: data),
                        ),
                      );
                    },
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
