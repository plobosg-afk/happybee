import 'package:cloud_firestore/cloud_firestore.dart';

class PerfilNino {
  final String id;
  final String apoderadoUid;
  final String nombre;
  final int edad;
  final String avatar;

  PerfilNino({
    required this.id,
    required this.apoderadoUid,
    required this.nombre,
    required this.edad,
    required this.avatar,
  });

  factory PerfilNino.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return PerfilNino(
      id: doc.id,
      apoderadoUid: data['apoderadoUid'] ?? '',
      nombre: data['nombre'] ?? '',
      edad: (data['edad'] is int)
          ? data['edad']
          : int.tryParse('${data['edad']}') ?? 7,
      avatar: data['avatar'] ?? 'abeja',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'apoderadoUid': apoderadoUid,
      'nombre': nombre,
      'edad': edad,
      'avatar': avatar,
    };
  }
}

class SesionCepillado {
  final String id;
  final String childId;
  final String childNombre;
  final String apoderadoUid;
  final DateTime fecha;
  final int duracionSegundos;
  final String estado;
  final String evidenciaUrl;
  final String estadoEvidencia;

  SesionCepillado({
    required this.id,
    required this.childId,
    required this.childNombre,
    required this.apoderadoUid,
    required this.fecha,
    required this.duracionSegundos,
    required this.estado,
    required this.evidenciaUrl,
    required this.estadoEvidencia,
  });

  factory SesionCepillado.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final rawFecha = data['fecha'];
    DateTime fechaParsed = DateTime.now();
    if (rawFecha is Timestamp) {
      fechaParsed = rawFecha.toDate();
    } else if (rawFecha is String) {
      fechaParsed = DateTime.tryParse(rawFecha) ?? DateTime.now();
    }
    return SesionCepillado(
      id: doc.id,
      childId: data['childId'] ?? '',
      childNombre: data['childNombre'] ?? 'Niño/a',
      apoderadoUid: data['apoderadoUid'] ?? '',
      fecha: fechaParsed,
      duracionSegundos: data['duracion'] ?? 120,
      estado: data['estado'] ?? 'completada',
      evidenciaUrl: data['evidenciaUrl'] ?? '',
      estadoEvidencia: data['estadoEvidencia'] ?? 'sin_evidencia',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'childId': childId,
      'childNombre': childNombre,
      'apoderadoUid': apoderadoUid,
      'fecha': Timestamp.fromDate(fecha),
      'duracion': duracionSegundos,
      'estado': estado,
      'evidenciaUrl': evidenciaUrl,
      'estadoEvidencia': estadoEvidencia,
    };
  }
}