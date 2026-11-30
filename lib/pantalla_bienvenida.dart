import 'package:flutter/material.dart';
import 'tema_happybee.dart';
import 'pantalla_login.dart';
import 'pantalla_registro.dart';

class PantallaBienvenida extends StatelessWidget {
  const PantallaBienvenida({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/brand/logo/2021- Logo 02.png',
                height: 170,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.emoji_nature,
                  size: 110,
                  color: TemaHappyBee.azulPrincipal,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'HappyBee',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: TemaHappyBee.azulPrincipal,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Guía interactiva de cepillado dental para niños de 7 a 12 años y seguimiento para apoderados.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: TemaHappyBee.negroFranjas,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PantallaLogin()),
                  );
                },
                child: const Text('INGRESAR COMO APODERADO'),
              ),
              const SizedBox(height: 14),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  side: const BorderSide(
                    color: TemaHappyBee.azulPrincipal,
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PantallaRegistro()),
                  );
                },
                child: const Text(
                  'CREAR CUENTA APODERADO',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: TemaHappyBee.azulPrincipal,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}