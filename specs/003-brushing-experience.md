# SPEC-003: GuÃ­a Interactiva y TÃ©cnica de Cepillado (RF-05, RF-06, RF-07) - v1.0 [Aprobado]
- **Objetivo:** Temporizador de 120s en 4 zonas bucales de 30s con movimiento de barrido y registro Ãºnico en brushing_sessions/{sessionId}.
- **Actor:** NiÃ±o (7-12 aÃ±os) supervisado por Apoderado.
- **Precondiciones:** Perfil infantil activo.
- **Flujo Principal:** Cuenta regresiva 02:00 a 00:00 cambiando de cuadrante cada 30s. Al terminar bloquea doble toque (_guardando) y guarda sesiÃ³n.
- **Flujo Error / Alternativo:** ConfirmaciÃ³n antes de abandonar sesiÃ³n incompleta.
- **Criterios de AceptaciÃ³n:** CA-01 Cambio de zonas cada 30s; CA-02 Registro Ãºnico en Firestore.
- **Pruebas:** P-06, P-09.