import 'dart:convert';
import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../core/theme/app_theme.dart';
import '../../services/firestore_service.dart';

class CameraEvidenceScreen extends StatefulWidget {
  final String childId;
  final String childName;
  final int durationSeconds;

  const CameraEvidenceScreen({
    super.key,
    required this.childId,
    required this.childName,
    required this.durationSeconds,
  });

  @override
  State<CameraEvidenceScreen> createState() => _CameraEvidenceScreenState();
}

class _CameraEvidenceScreenState extends State<CameraEvidenceScreen> {
  CameraController? _controller;
  XFile? _capturedFile;
  String? _errorMessage;
  bool _isInitializing = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      setState(() {
        _errorMessage =
            'Permiso de cámara denegado. Habilítalo en los ajustes de tu teléfono para registrar la evidencia.';
        _isInitializing = false;
      });
      return;
    }

    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) {
        setState(() {
          _errorMessage = 'No se encontró una cámara disponible en el dispositivo.';
          _isInitializing = false;
        });
        return;
      }

      // Usar cámara frontal preferentemente para selfie de sonrisa, o la primera disponible
      final selectedCamera = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      _controller = CameraController(
        selectedCamera,
        ResolutionPreset.low, // Baja resolución para optimizar peso en Firestore Base64
        enableAudio: false,
      );

      await _controller!.initialize();
      if (mounted) setState(() => _isInitializing = false);
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Error al iniciar la cámara: $e';
          _isInitializing = false;
        });
      }
    }
  }

  Future<void> _takePhoto() async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    try {
      final file = await _controller!.takePicture();
      setState(() => _capturedFile = file);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al capturar foto: $e')),
        );
      }
    }
  }

  Future<void> _confirmAndSave() async {
    if (_capturedFile == null) return;
    setState(() => _isSaving = true);
    try {
      final bytes = await File(_capturedFile!.path).readAsBytes();
      final base64Image = base64Encode(bytes);

      await FirestoreService().saveBrushingSession(
        childId: widget.childId,
        childName: widget.childName,
        durationSeconds: widget.durationSeconds,
        photoBase64: base64Image,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('¡Cepillado registrado con éxito! 🌟'),
            backgroundColor: AppColors.mintFresh,
          ),
        );
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar sesión: $e'),
            backgroundColor: AppColors.coralAlert,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Evidencia de Sonrisa')),
      body: _isInitializing
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.no_photography,
                            size: 64, color: AppColors.coralAlert),
                        const SizedBox(height: 16),
                        Text(_errorMessage!, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => openAppSettings(),
                          child: const Text('Abrir Ajustes'),
                        ),
                      ],
                    ),
                  ),
                )
              : Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text(
                        '¡Toma una foto real mostrando esa sonrisa limpia!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: _capturedFile == null
                              ? CameraPreview(_controller!)
                              : Image.file(
                                  File(_capturedFile!.path),
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: _capturedFile == null
                          ? SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: _takePhoto,
                                icon: const Icon(Icons.camera_alt),
                                label: const Text('Capturar Fotografía'),
                              ),
                            )
                          : Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: _isSaving
                                        ? null
                                        : () => setState(() => _capturedFile = null),
                                    child: const Text('Repetir Foto'),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: _isSaving ? null : _confirmAndSave,
                                    child: _isSaving
                                        ? const SizedBox(
                                            height: 20,
                                            width: 20,
                                            child: CircularProgressIndicator(
                                                strokeWidth: 2),
                                          )
                                        : const Text('Guardar Sesión'),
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
