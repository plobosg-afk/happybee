# SPEC-004: Evidencia Fotográfica con Cámara Real (RF-08) - v1.0 [Aprobado]
- **Objetivo:** Capturar foto real aleatoria durante sesión activa y subirla a Firebase Storage (evidences/{apoderadoUid}/{sessionId}.jpg).
- **Actor:** Niño durante sesión activa, con permiso del Apoderado.
- **Precondiciones:** Plugin camera, permiso CAMERA y Storage activo.
- **Flujo Principal:** Solicita permiso al iniciar, sortea segundo aleatorio (25-95s), captura foto real y guarda URL con estadoEvidencia: "capturada".
- **Flujo Error / Alternativo:** Permiso denegado o fallo de cámara permite finalizar y guarda estadoEvidencia: "sin_evidencia".
- **Criterios de Aceptación:** CA-01 Archivo real en Storage; CA-02 Continuidad garantizada sin permiso.
- **Pruebas:** P-07, P-08.