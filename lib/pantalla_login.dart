import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'tema_happybee.dart';
import 'pantalla_registro.dart';
import 'pantallas_home.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _correoController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _cargando = false;

  Future<void> _iniciarSesion() async {
    final correo = _correoController.text.trim();
    final pass = _passwordController.text.trim();
    if (correo.isEmpty || pass.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ingresa tu correo y contraseña.')),
      );
      return;
    }

    setState(() => _cargando = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: correo,
        password: pass,
      );
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomeApoderado()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      String msg = 'Credenciales incorrectas.';
      if (e.code == 'invalid-email') msg = 'El formato del correo no es válido.';
      if (e.code == 'user-disabled') msg = 'Esta cuenta está deshabilitada.';
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo iniciar sesión. Revisa tu conexión.')),
      );
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ingresar a HappyBee')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Image.asset(
              'assets/brand/logo/2021- Round Logo 02.png',
              height: 110,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.account_circle,
                size: 80,
                color: TemaHappyBee.azulPrincipal,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _correoController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                prefixIcon: Icon(Icons.lock_outline),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            _cargando
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _iniciarSesion,
                    child: const Text('INGRESAR'),
                  ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const PantallaRegistro()),
                );
              },
              child: const Text('¿No tienes cuenta? Regístrate como Apoderado'),
            ),
          ],
        ),
      ),
    );
  }
}