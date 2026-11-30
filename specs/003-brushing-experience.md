# SPEC-003: Guía Interactiva y Técnica de Cepillado (RF-05, RF-06, RF-07) - v1.0 [Aprobado]
- **Objetivo:** Temporizador de 120s en 4 zonas bucales de 30s con movimiento de barrido y registro único en brushing_sessions/{sessionId}.
- **Actor:** Niño (7-12 años) supervisado por Apoderado.
- **Precondiciones:** Perfil infantil activo.
- **Flujo Principal:** Cuenta regresiva 02:00 a 00:00 cambiando de cuadrante cada 30s. Al terminar bloquea doble toque (_guardando) y guarda sesión.
- **Flujo Error / Alternativo:** Confirmación antes de abandonar sesión incompleta.
- **Criterios de Aceptación:** CA-01 Cambio de zonas cada 30s; CA-02 Registro único en Firestore.
- **Pruebas:** P-06, P-09.