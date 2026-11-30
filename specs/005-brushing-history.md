# SPEC-005: Panel del Apoderado e Historial (RF-26) - v1.0 [Aprobado]
- **Objetivo:** Visualizar perfil infantil, total de sesiones e historial cronolÃ³gico filtrado por apoderadoUid.
- **Actor:** Apoderado autenticado.
- **Precondiciones:** SesiÃ³n activa y registros en Firestore.
- **Flujo Principal:** Consulta children y brushing_sessions del apoderado actual mostrando fecha, duraciÃ³n y estado de evidencia.
- **Flujo Error / Alternativo:** Mensaje amigable si aÃºn no existen sesiones.
- **Criterios de AceptaciÃ³n:** CA-01 Datos actualizados en panel; CA-02 Bloqueo entre distintos apoderados.
- **Pruebas:** P-10, P-11.