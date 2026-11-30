# Matriz de Pruebas Funcionales - HappyBee MVP

| ID | Escenario | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- |
| **P-01** | Registro con datos vÃ¡lidos | Cuenta creada en Firebase Auth y users/{uid} en Firestore. | Pendiente |
| **P-02** | Inicio de sesiÃ³n vÃ¡lido | Acceso al panel principal autorizado. | Pendiente |
| **P-03** | Inicio de sesiÃ³n invÃ¡lido | Acceso rechazado con mensaje comprensible. | Pendiente |
| **P-04** | Crear y editar perfil infantil | Datos guardados y recuperados desde Firestore. | Pendiente |
| **P-05** | Cerrar y reabrir aplicaciÃ³n | Datos persisten y sesiÃ³n activa gestionada correctamente. | Pendiente |
| **P-06** | Iniciar sesiÃ³n de cepillado | Temporizador 02:00 y guÃ­a visual comienzan correctamente. | Pendiente |
| **P-07** | Captura aleatoria en sesiÃ³n activa | CÃ¡mara real toma fotografÃ­a tras autorizaciÃ³n y sube a Storage. | Pendiente |
| **P-08** | Permiso de cÃ¡mara denegado | SesiÃ³n finaliza y queda guardada como sin_evidencia. | Pendiente |
| **P-09** | Finalizar sesiÃ³n | Guarda fecha, duraciÃ³n, estado y perfil sin duplicados. | Pendiente |
| **P-10** | Acceso a datos de otro apoderado | Bloqueado por Firebase Security Rules (permission-denied). | Pendiente |
| **P-11** | Consultar panel e historial | Muestra registros del perfil autorizado. | Pendiente |
| **P-12** | Instalar APK release | InstalaciÃ³n y ejecuciÃ³n limpia en Android fÃ­sico. | Pendiente |