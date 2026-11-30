import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'tema_happybee.dart';
import 'modelos.dart';
import 'pantalla_bienvenida.dart';
import 'pantalla_perfil.dart';
import 'pantalla_cepillado.dart';

class HomeApoderado extends StatelessWidget {
  const HomeApoderado({super.key});

  IconData _iconoAvatar(String avatar) {
    switch (avatar) {
      case 'estrella':
        return Icons.star_rounded;
      case 'cohete':
        return Icons.rocket_launch_rounded;
      case 'sonrisa':
        return Icons.sentiment_very_satisfied_rounded;
      default:
        return Icons.emoji_nature;
    }
  }

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel del Apoderado'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const PantallaBienvenida()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('children')
            .where('apoderadoUid', isEqualTo: uid)
            .snapshots(),
        builder: (context, childSnap) {
          if (childSnap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docsNinos = childSnap.data?.docs ?? [];
          final PerfilNino? perfilNino =
              docsNinos.isNotEmpty ? PerfilNino.fromDoc(docsNinos.first) : null;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Tarjeta de Perfil Infantil
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: TemaHappyBee.azulPrincipal, width: 2),
                  ),
                  child: perfilNino == null
                      ? Column(
                          children: [
                            const Icon(
                              Icons.child_care,
                              size: 48,
                              color: TemaHappyBee.azulPrincipal,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Aún no hay un perfil infantil registrado',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              icon: const Icon(Icons.add),
                              label: const Text('CREAR PERFIL INFANTIL'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const PantallaPerfilNino(),
                                  ),
                                );
                              },
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 28,
                                  backgroundColor:
                                      TemaHappyBee.amarilloPrincipal,
                                  child: Icon(
                                    _iconoAvatar(perfilNino.avatar),
                                    size: 32,
                                    color: TemaHappyBee.azulPrincipal,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        perfilNino.nombre,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: TemaHappyBee.azulPrincipal,
                                        ),
                                      ),
                                      Text(
                                        'Edad: ${perfilNino.edad} años',
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Editar perfil',
                                  icon: const Icon(
                                    Icons.edit,
                                    color: TemaHappyBee.azulPrincipal,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => PantallaPerfilNino(
                                          perfilExistente: perfilNino,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: TemaHappyBee.amarilloPrincipal,
                                foregroundColor: TemaHappyBee.negroFranjas,
                              ),
                              icon: const Icon(Icons.play_circle_fill, size: 26),
                              label: const Text('COMENZAR CEPILLADO (2 MIN)'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => PantallaCepillado(
                                      perfilNino: perfilNino,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                ),
                const SizedBox(height: 24),

                // Historial de sesiones del apoderado
                const Text(
                  'Historial de Sesiones',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: TemaHappyBee.azulPrincipal,
                  ),
                ),
                const SizedBox(height: 10),
                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('brushing_sessions')
                      .where('apoderadoUid', isEqualTo: uid)
                      .snapshots(),
                  builder: (context, sesSnap) {
                    if (sesSnap.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final sesiones = (sesSnap.data?.docs ?? [])
                        .map((d) => SesionCepillado.fromDoc(d))
                        .toList()
                      ..sort((a, b) => b.fecha.compareTo(a.fecha));

                    final conFoto = sesiones
                        .where((s) => s.estadoEvidencia == 'capturada')
                        .length;

                    return Column(
                      children: [
                        // Resumen metricas basicas
                        Row(
                          children: [
                            Expanded(
                              child: _tarjetaMetrica(
                                'Sesiones Totales',
                                '${sesiones.length}',
                                Icons.check_circle_outline,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _tarjetaMetrica(
                                'Con Evidencia',
                                '$conFoto',
                                Icons.camera_alt_outlined,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        if (sesiones.isEmpty)
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text(
                              'Aún no hay sesiones registradas. ¡Inicia el primer cepillado guiado!',
                              textAlign: TextAlign.center,
                            ),
                          )
                        else
                          ...sesiones.map((s) {
                            final fechaTxt =
                                '${s.fecha.day.toString().padLeft(2, '0')}/${s.fecha.month.toString().padLeft(2, '0')}/${s.fecha.year} ${s.fecha.hour.toString().padLeft(2, '0')}:${s.fecha.minute.toString().padLeft(2, '0')}';
                            final tieneFoto =
                                s.estadoEvidencia == 'capturada' &&
                                    s.evidenciaUrl.isNotEmpty;

                            return Card(
                              color: Colors.white,
                              margin: const EdgeInsets.only(bottom: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: tieneFoto
                                      ? TemaHappyBee.celesteClaro
                                      : TemaHappyBee.cremaFondo,
                                  child: Icon(
                                    tieneFoto
                                        ? Icons.photo_camera
                                        : Icons.timer_outlined,
                                    color: TemaHappyBee.azulPrincipal,
                                  ),
                                ),
                                title: Text(
                                  '${s.childNombre} - ${s.duracionSegundos}s',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                subtitle: Text(
                                  '$fechaTxt\nEvidencia: ${tieneFoto ? 'Capturada' : 'Sin evidencia'}',
                                ),
                                isThreeLine: true,
                                trailing: tieneFoto
                                    ? IconButton(
                                        icon: const Icon(
                                          Icons.visibility,
                                          color: TemaHappyBee.azulPrincipal,
                                        ),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (_) => AlertDialog(
                                              title: const Text(
                                                  'Evidencia de Cepillado'),
                                              content: Image.network(
                                                s.evidenciaUrl,
                                                errorBuilder: (_, __, ___) =>
                                                    const Text(
                                                        'No se pudo cargar la imagen.'),
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () =>
                                                      Navigator.pop(context),
                                                  child: const Text('CERRAR'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    : null,
                              ),
                            );
                          }),
                      ],
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _tarjetaMetrica(String titulo, String valor, IconData icono) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: TemaHappyBee.celesteClaro,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icono, color: TemaHappyBee.azulPrincipal),
          const SizedBox(height: 4),
          Text(
            valor,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: TemaHappyBee.azulPrincipal,
            ),
          ),
          Text(titulo, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}