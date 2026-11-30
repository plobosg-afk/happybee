# Matriz de Pruebas Funcionales - HappyBee MVP

| ID | Escenario | Resultado Esperado | Estado |
| :--- | :--- | :--- | :--- |
| **P-01** | Registro con datos válidos | Cuenta creada en Firebase Auth y users/{uid} en Firestore. | Pendiente |
| **P-02** | Inicio de sesión válido | Acceso al panel principal autorizado. | Pendiente |
| **P-03** | Inicio de sesión inválido | Acceso rechazado con mensaje comprensible. | Pendiente |
| **P-04** | Crear y editar perfil infantil | Datos guardados y recuperados desde Firestore. | Pendiente |
| **P-05** | Cerrar y reabrir aplicación | Datos persisten y sesión activa gestionada correctamente. | Pendiente |
| **P-06** | Iniciar sesión de cepillado | Temporizador 02:00 y guía visual comienzan correctamente. | Pendiente |
| **P-07** | Captura aleatoria en sesión activa | Cámara real toma fotografía tras autorización y sube a Storage. | Pendiente |
| **P-08** | Permiso de cámara denegado | Sesión finaliza y queda guardada como sin_evidencia. | Pendiente |
| **P-09** | Finalizar sesión | Guarda fecha, duración, estado y perfil sin duplicados. | Pendiente |
| **P-10** | Acceso a datos de otro apoderado | Bloqueado por Firebase Security Rules (permission-denied). | Pendiente |
| **P-11** | Consultar panel e historial | Muestra registros del perfil autorizado. | Pendiente |
| **P-12** | Instalar APK release | Instalación y ejecución limpia en Android físico. | Pendiente |