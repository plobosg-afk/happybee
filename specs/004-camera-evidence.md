# SPEC-004: Evidencia FotogrÃ¡fica con CÃ¡mara Real (RF-08) - v1.0 [Aprobado]
- **Objetivo:** Capturar foto real aleatoria durante sesiÃ³n activa y subirla a Firebase Storage (evidences/{apoderadoUid}/{sessionId}.jpg).
- **Actor:** NiÃ±o durante sesiÃ³n activa, con permiso del Apoderado.
- **Precondiciones:** Plugin camera, permiso CAMERA y Storage activo.
- **Flujo Principal:** Solicita permiso al iniciar, sortea segundo aleatorio (25-95s), captura foto real y guarda URL con estadoEvidencia: "capturada".
- **Flujo Error / Alternativo:** Permiso denegado o fallo de cÃ¡mara permite finalizar y guarda estadoEvidencia: "sin_evidencia".
- **Criterios de AceptaciÃ³n:** CA-01 Archivo real en Storage; CA-02 Continuidad garantizada sin permiso.
- **Pruebas:** P-07, P-08.