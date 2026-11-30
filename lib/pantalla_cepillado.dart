import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';

import 'modelos.dart';
import 'tema_happybee.dart';

class PantallaCepillado extends StatefulWidget {
  final PerfilNino perfilNino;

  const PantallaCepillado({super.key, required this.perfilNino});

  @override
  State<PantallaCepillado> createState() => _PantallaCepilladoState();
}

class _PantallaCepilladoState extends State<PantallaCepillado> {
  // Constante configurable para pruebas (estandar MVP: 120 segundos = 2 minutos)
  static const int duracionEstandarSegundos = 120;

  late int _segundosRestantes;
  late int _segundoCapturaAleatoria;
  Timer? _timer;

  CameraController? _cameraController;
  bool _camaraDisponible = false;
  bool _fotoIntentada = false;
  String _estadoEvidencia = 'sin_evidencia';
  String _evidenciaUrl = '';
  bool _guardando = false;
  String? _mensajeCamara;

  @override
  void initState() {
    super.initState();
    _segundosRestantes = duracionEstandarSegundos;
    // Segundo aleatorio dentro de la sesion activa (entre seg 25 y seg 95)
    final maxRango = (duracionEstandarSegundos - 25).clamp(10, 70);
    _segundoCapturaAleatoria = 20 + Random().nextInt(maxRango);
    _iniciarCamaraYTemporizador();
  }

  Future<void> _iniciarCamaraYTemporizador() async {
    await _inicializarCamara();
    _iniciarTemporizador();
  }

  Future<void> _inicializarCamara() async {
    try {
      final camaras = await availableCameras();
      if (camaras.isEmpty) {
        if (mounted) {
          setState(() {
            _camaraDisponible = false;
            _mensajeCamara = 'Sin cámara disponible. La sesión continuará sin evidencia.';
          });
        }
        return;
      }

      final camaraFrontal = camaras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => camaras.first,
      );

      final controller = CameraController(
        camaraFrontal,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }

      setState(() {
        _cameraController = controller;
        _camaraDisponible = true;
        _mensajeCamara = 'Cámara lista: se tomará una foto de validación durante el cepillado.';
      });
    } catch (_) {
      // Si el usuario niega permiso de camara o ocurre error, la sesion NO se bloquea
      if (mounted) {
        setState(() {
          _camaraDisponible = false;
          _estadoEvidencia = 'sin_evidencia';
          _mensajeCamara = 'Permiso de cámara denegado. La sesión continuará y se guardará sin evidencia.';
        });
      }
    }
  }

  void _iniciarTemporizador() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (!mounted) {
        timer.cancel();
        return;
      }

      final transcurridos = duracionEstandarSegundos - _segundosRestantes;
      if (!_fotoIntentada && transcurridos >= _segundoCapturaAleatoria) {
        _fotoIntentada = true;
        _capturarYSubirEvidencia();
      }

      if (_segundosRestantes <= 1) {
        timer.cancel();
        setState(() => _segundosRestantes = 0);
        await _finalizarYGuardarSesion();
      } else {
        setState(() => _segundosRestantes--);
      }
    });
  }

  Future<void> _capturarYSubirEvidencia() async {
    if (!_camaraDisponible ||
        _cameraController == null ||
        !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      final XFile archivo = await _cameraController!.takePicture();
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final nombreArchivo = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = FirebaseStorage.instance
          .ref()
          .child('evidences/$uid/$nombreArchivo');

      await ref.putFile(File(archivo.path));
      final url = await ref.getDownloadURL();

      if (mounted) {
        setState(() {
          _evidenciaUrl = url;
          _estadoEvidencia = 'capturada';
          _mensajeCamara = '¡Evidencia fotográfica capturada con éxito!';
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _estadoEvidencia = 'sin_evidencia';
          _mensajeCamara = 'No se pudo subir la foto; la sesión se guardará sin evidencia.';
        });
      }
    }
  }

  Future<void> _finalizarYGuardarSesion() async {
    if (_guardando) return;
    setState(() => _guardando = true);

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance.collection('brushing_sessions').add({
        'childId': widget.perfilNino.id,
        'childNombre': widget.perfilNino.nombre,
        'apoderadoUid': uid,
        'fecha': Timestamp.now(),
        'duracion': duracionEstandarSegundos,
        'estado': 'completada',
        'evidenciaUrl': _evidenciaUrl,
        'estadoEvidencia': _estadoEvidencia,
      });

      if (!mounted) return;
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          backgroundColor: TemaHappyBee.cremaFondo,
          title: const Text(
            '¡Cepillado Completado!',
            style: TextStyle(
              color: TemaHappyBee.azulPrincipal,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            '¡Excelente trabajo, ${widget.perfilNino.nombre}! Completaste los 2 minutos de cepillado.\n\nEstado de evidencia: ${_estadoEvidencia == 'capturada' ? 'Foto registrada' : 'Sin evidencia'}',
          ),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('VOLVER AL PANEL'),
            ),
          ],
        ),
      );
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() => _guardando = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar sesión: $e')),
        );
      }
    }
  }

  int get _zonaActual {
    final transcurridos = duracionEstandarSegundos - _segundosRestantes;
    final bloque = (transcurridos ~/ (duracionEstandarSegundos ~/ 4)).clamp(0, 3);
    return bloque;
  }

  Map<String, String> get _infoZona {
    switch (_zonaActual) {
      case 0:
        return {
          'titulo': 'Zona 1 de 4: Superior Derecha',
          'instruccion': 'Cepilla con movimiento de barrido suave desde la encía hacia abajo, por fuera y por dentro.',
        };
      case 1:
        return {
          'titulo': 'Zona 2 de 4: Superior Izquierda',
          'instruccion': 'Realiza barrido vertical desde la encía hacia el borde del diente en todo el lado superior izquierdo.',
        };
      case 2:
        return {
          'titulo': 'Zona 3 de 4: Inferior Izquierda',
          'instruccion': 'Cepilla con movimiento de barrido desde la encía hacia arriba en los dientes inferiores izquierdos.',
        };
      default:
        return {
          'titulo': 'Zona 4 de 4: Inferior Derecha y Muelas',
          'instruccion': 'Barrido suave hacia arriba, cepilla las muelas en círculos y limpia suavemente la lengua.',
        };
    }
  }

  String _formatearTiempo(int totalSeg) {
    final min = (totalSeg ~/ 60).toString().padLeft(2, '0');
    final seg = (totalSeg % 60).toString().padLeft(2, '0');
    return '$min:$seg';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final zona = _infoZona;
    final progreso = 1.0 - (_segundosRestantes / duracionEstandarSegundos);

    return Scaffold(
      appBar: AppBar(
        title: Text('Cepillado de ${widget.perfilNino.nombre}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Temporizador visual 02:00
            Container(
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
              decoration: BoxDecoration(
                color: TemaHappyBee.amarilloPrincipal,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: TemaHappyBee.azulPrincipal, width: 2.5),
              ),
              child: Column(
                children: [
                  Text(
                    _formatearTiempo(_segundosRestantes),
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: TemaHappyBee.negroFranjas,
                    ),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: progreso.clamp(0.0, 1.0),
                    minHeight: 10,
                    backgroundColor: Colors.white,
                    color: TemaHappyBee.azulPrincipal,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Diagrama visual de 4 zonas bucales
            Row(
              children: [
                _cuadranteWidget(0, 'Sup. Der.'),
                const SizedBox(width: 8),
                _cuadranteWidget(1, 'Sup. Izq.'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _cuadranteWidget(3, 'Inf. Der.'),
                const SizedBox(width: 8),
                _cuadranteWidget(2, 'Inf. Izq.'),
              ],
            ),
            const SizedBox(height: 16),

            // Instruccion tecnica de barrido
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: TemaHappyBee.azulMedio),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.cleaning_services_rounded,
                          color: TemaHappyBee.azulPrincipal),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          zona['titulo']!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: TemaHappyBee.azulPrincipal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    zona['instruccion']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Vista previa real de camara + aviso de privacidad
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: TemaHappyBee.celesteClaro,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_camaraDisponible &&
                        _cameraController != null &&
                        _cameraController!.value.isInitialized)
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: CameraPreview(_cameraController!),
                        ),
                      )
                    else
                      const Icon(
                        Icons.no_photography_outlined,
                        size: 42,
                        color: TemaHappyBee.azulPrincipal,
                      ),
                    const SizedBox(height: 6),
                    Text(
                      _mensajeCamara ?? 'Iniciando verificación...',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: TemaHappyBee.negroFranjas,
                      ),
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

  Widget _cuadranteWidget(int indice, String etiqueta) {
    final activo = _zonaActual == indice;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: activo ? TemaHappyBee.azulPrincipal : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: activo
                ? TemaHappyBee.amarilloPrincipal
                : TemaHappyBee.azulSuave,
            width: activo ? 2.5 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              activo ? Icons.brush_rounded : Icons.check_circle_outline,
              color: activo
                  ? TemaHappyBee.amarilloPrincipal
                  : TemaHappyBee.azulMedio,
              size: 20,
            ),
            const SizedBox(height: 4),
            Text(
              etiqueta,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
                color: activo ? Colors.white : TemaHappyBee.negroFranjas,
              ),
            ),
          ],
        ),
      ),
    );
  }
}