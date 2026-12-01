import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';

class SessionDetailScreen extends StatelessWidget {
  final Map<String, dynamic> sessionData;

  const SessionDetailScreen({super.key, required this.sessionData});

  @override
  Widget build(BuildContext context) {
    final childName = sessionData['childName'] ?? 'Niño/a';
    final duration = sessionData['durationSeconds'] ?? 0;
    final photoBase64 = sessionData['photoBase64'] as String?;
    final timestamp = sessionData['completedAt'] as Timestamp?;
    final dateStr = timestamp != null
        ? DateFormat('dd/MM/yyyy - HH:mm').format(timestamp.toDate())
        : 'Fecha registrada';

    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Cepillado')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (photoBase64 != null && photoBase64.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.memory(
                  base64Decode(photoBase64),
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 220,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.beeYellow.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(Icons.image_not_supported, size: 64),
              ),
            const SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.face, color: AppColors.goldenHoney),
                      title: const Text('Perfil'),
                      subtitle: Text(childName),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.calendar_today,
                          color: AppColors.mintFresh),
                      title: const Text('Fecha y Hora'),
                      subtitle: Text(dateStr),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.timer, color: AppColors.darkBrown),
                      title: const Text('Duración real'),
                      subtitle: Text('$duration segundos'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
