import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'camera_evidence_screen.dart';

class BrushingSessionScreen extends StatefulWidget {
  final String childId;
  final String childName;
  final String ageGroup;

  const BrushingSessionScreen({
    super.key,
    required this.childId,
    required this.childName,
    required this.ageGroup,
  });

  @override
  State<BrushingSessionScreen> createState() => _BrushingSessionScreenState();
}

class _BrushingSessionScreenState extends State<BrushingSessionScreen> {
  static const int _totalDuration = 120; // 4 cuadrantes x 30 segundos
  int _elapsedSeconds = 0;
  Timer? _timer;
  bool _isRunning = false;

  final List<String> _quadrants = const [
    '1. Superior Derecho',
    '2. Superior Izquierdo',
    '3. Inferior Izquierdo',
    '4. Inferior Derecho',
  ];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
    } else {
      setState(() => _isRunning = true);
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (_elapsedSeconds >= _totalDuration) {
          timer.cancel();
          setState(() => _isRunning = false);
          _goToCamera();
        } else {
          setState(() => _elapsedSeconds++);
        }
      });
    }
  }

  void _goToCamera() {
    _timer?.cancel();
    setState(() => _isRunning = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => CameraEvidenceScreen(
          childId: widget.childId,
          childName: widget.childName,
          durationSeconds: _elapsedSeconds > 0 ? _elapsedSeconds : 1,
        ),
      ),
    );
  }

  String _motivationalMessage() {
    switch (widget.ageGroup) {
      case '3-5':
        return '¡Como una abejita feliz! Haz circulitos suaves en tus dientecitos 🐝✨';
      case '6-8':
        return '¡Super cepillado! Limpia bien las muelitas para vencer a las caries 🛡️🦷';
      default:
        return 'Mantén un ángulo de 45° y cepilla suavemente cada cuadrante por 30 segundos 💪';
    }
  }

  String _formatTime(int seconds) {
    final remaining = (_totalDuration - seconds).clamp(0, _totalDuration);
    final mins = (remaining ~/ 60).toString().padLeft(2, '0');
    final secs = (remaining % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final quadrantIndex = (_elapsedSeconds ~/ 30).clamp(0, 3);
    final progress = (_elapsedSeconds / _totalDuration).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(title: Text('Cepillado de ${widget.childName}')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.beeYellow.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                _motivationalMessage(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              _quadrants[quadrantIndex],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Cuadrante ${quadrantIndex + 1} de 4',
              style: const TextStyle(fontSize: 15, color: Colors.black54),
            ),
            const Spacer(),
            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 190,
                  height: 190,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 14,
                    backgroundColor: AppColors.beeYellow.withValues(alpha: 0.3),
                    color: AppColors.mintFresh,
                  ),
                ),
                Text(
                  _formatTime(_elapsedSeconds),
                  style: const TextStyle(
                    fontFamily: 'Heatwood',
                    fontSize: 40,
                    color: AppColors.darkBrown,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _toggleTimer,
                    icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                    label: Text(_isRunning
                        ? 'Pausar'
                        : (_elapsedSeconds == 0 ? 'Iniciar' : 'Reanudar')),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (_elapsedSeconds > 0)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.darkBrown,
                    side: const BorderSide(color: AppColors.darkBrown, width: 2),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: _goToCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Finalizar y Tomar Foto'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
