# SPEC-001: AutenticaciÃ³n de Apoderado (RF-01 / RF-02) - v1.0 [Aprobado]
- **Objetivo:** Registro, inicio y cierre de sesiÃ³n de apoderados con Firebase Auth y persistencia en users/{uid}.
- **Actor:** Apoderado.
- **Precondiciones:** Firebase Auth (Email/Password) activo.
- **Flujo Principal:** Registro (nombre, correo, clave >= 6 caracteres) crea usuario en Auth y users/{uid} con rol "apoderado". Login valida credenciales y redirige al panel.
- **Flujo Error / Alternativo:** Credenciales invÃ¡lidas muestran alerta en espaÃ±ol. Al reiniciar la app, authStateChanges() mantiene la sesiÃ³n hasta signOut().
- **Criterios de AceptaciÃ³n:** CA-01 Usuario creado en Firebase; CA-02 Rechazo con mensaje claro; CA-03 Persistencia al reabrir app.
- **Pruebas:** P-01, P-02, P-03, P-05.