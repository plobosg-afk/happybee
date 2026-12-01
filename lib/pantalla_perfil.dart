import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'tema_happybee.dart';
import 'modelos.dart';

class PantallaPerfilNino extends StatefulWidget {
  final PerfilNino? perfilExistente;

  const PantallaPerfilNino({super.key, this.perfilExistente});

  @override
  State<PantallaPerfilNino> createState() => _PantallaPerfilNinoState();
}

class _PantallaPerfilNinoState extends State<PantallaPerfilNino> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  int _edadSeleccionada = 8;
  String _avatarSeleccionado = 'abeja';
  bool _guardando = false;

  final Map<String, IconData> _avatares = {
    'abeja': Icons.emoji_nature,
    'estrella': Icons.star_rounded,
    'cohete': Icons.rocket_launch_rounded,
    'sonrisa': Icons.sentiment_very_satisfied_rounded,
  };

  @override
  void initState() {
    super.initState();
    if (widget.perfilExistente != null) {
      _nombreController.text = widget.perfilExistente!.nombre;
      _edadSeleccionada = widget.perfilExistente!.edad.clamp(7, 12);
      _avatarSeleccionado = widget.perfilExistente!.avatar;
    }
  }

  Future<void> _guardarPerfil() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _guardando = true);

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final col = FirebaseFirestore.instance.collection('children');

      final datos = {
        'apoderadoUid': uid,
        'nombre': _nombreController.text.trim(),
        'edad': _edadSeleccionada,
        'avatar': _avatarSeleccionado,
      };

      if (widget.perfilExistente != null) {
        await col.doc(widget.perfilExistente!.id).update(datos);
      } else {
        await col.add(datos);
      }

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Perfil infantil guardado correctamente.')),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al guardar perfil: $e')),
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final esEdicion = widget.perfilExistente != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar Perfil Infantil' : 'Crear Perfil Infantil'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                'Datos del niÃ±o o niÃ±a (7 a 12 aÃ±os)',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: TemaHappyBee.azulPrincipal,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre o apodo del niÃ±o/a',
                  prefixIcon: Icon(Icons.child_care),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Ingresa un nombre' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                initialValue: _edadSeleccionada,
                decoration: const InputDecoration(
                  labelText: 'Edad (aÃ±os)',
                  prefixIcon: Icon(Icons.cake_outlined),
                ),
                items: [7, 8, 9, 10, 11, 12]
                    .map((e) => DropdownMenuItem(initialValue: e, child: Text('$e aÃ±os')))
                    .toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _edadSeleccionada = val);
                },
              ),
              const SizedBox(height: 24),
              const Text(
                'Selecciona un avatar:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: _avatares.entries.map((entry) {
                  final seleccionado = _avatarSeleccionado == entry.key;
                  return GestureDetector(
                    onTap: () => setState(() => _avatarSeleccionado = entry.key),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: seleccionado
                            ? TemaHappyBee.amarilloPrincipal
                            : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: seleccionado
                              ? TemaHappyBee.azulPrincipal
                              : TemaHappyBee.azulSuave,
                          width: seleccionado ? 3 : 1.5,
                        ),
                      ),
                      child: Icon(
                        entry.value,
                        size: 32,
                        color: TemaHappyBee.azulPrincipal,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              _guardando
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _guardarPerfil,
                      child: const Text('GUARDAR PERFIL INFANTIL'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
