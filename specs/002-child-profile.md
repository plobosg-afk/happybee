# SPEC-002: Perfil Infantil (RF-03) - v1.0 [Aprobado]
- **Objetivo:** Crear, consultar y editar perfil infantil (7 a 12 aÃ±os) en children/{childId}.
- **Actor:** Apoderado autenticado.
- **Precondiciones:** SesiÃ³n activa y Security Rules en children.
- **Flujo Principal:** Formulario guarda nombre, edad (7-12) y avatar vinculados a apoderadoUid.
- **Flujo Error / Alternativo:** Nombre vacÃ­o o edad fuera de 7-12 bloquean el guardado.
- **Criterios de AceptaciÃ³n:** CA-01 CRUD persistente en Firestore; CA-02 RecuperaciÃ³n al reiniciar app.
- **Pruebas:** P-04, P-05, P-10.