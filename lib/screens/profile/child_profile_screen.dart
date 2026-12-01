import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../services/firestore_service.dart';

class ChildProfileScreen extends StatefulWidget {
  final String? childId;
  final String? initialName;
  final int? initialAge;

  const ChildProfileScreen({
    super.key,
    this.childId,
    this.initialName,
    this.initialAge,
  });

  @override
  State<ChildProfileScreen> createState() => _ChildProfileScreenState();
}

class _ChildProfileScreenState extends State<ChildProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late int _selectedAge;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.initialName ?? '');
    _selectedAge = widget.initialAge ?? 6;
  }

  String _computeAgeGroup(int age) {
    if (age <= 5) return '3-5';
    if (age <= 8) return '6-8';
    return '9-12';
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);
    try {
      await FirestoreService().saveChildProfile(
        childId: widget.childId,
        name: _nameCtrl.text,
        age: _selectedAge,
        ageGroup: _computeAgeGroup(_selectedAge),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al guardar perfil: $e'),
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
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ageGroup = _computeAgeGroup(_selectedAge);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.childId == null ? 'Crear Perfil' : 'Editar Perfil'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.beeYellow,
                  child: Icon(Icons.child_care, size: 48, color: AppColors.darkBrown),
                ),
              ),
              const SizedBox(height: 24),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nombre o apodo del niño/a',
                  prefixIcon: Icon(Icons.face),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Ingresa el nombre' : null,
              ),
              const SizedBox(height: 20),
              const Text(
                'Edad del niño/a (3 a 12 años):',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<int>(
                initialValue: _selectedAge,
                decoration: const InputDecoration(prefixIcon: Icon(Icons.cake)),
                items: List.generate(10, (i) => i + 3)
                    .map((age) => DropdownMenuItem(
                          value: age,
                          child: Text('$age años'),
                        ))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedAge = val);
                },
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.beeYellow.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'Rango etario asignado: $ageGroup años\nLos mensajes y consejos se adaptarán automáticamente a esta etapa.',
                  style: const TextStyle(color: AppColors.darkBrown),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving ? null : _save,
                  child: _isSaving
                      ? const CircularProgressIndicator()
                      : const Text('Guardar Perfil'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
