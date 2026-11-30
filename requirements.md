# Requerimientos del Sistema - HappyBee MVP

| ID | Funcionalidad | Resultado Mínimo Verificable |
| :--- | :--- | :--- |
| **RF-01 / RF-02** | Usuarios y autenticación | Registro, login y logout con Firebase Auth (solo rol apoderado). |
| **RF-03** | Perfil infantil | Crear, consultar y actualizar perfil infantil (7-12 años) asociado al apoderadoUid. |
| **RF-05** | Registro de cepillado | Guardar fecha, hora, duración, estado y perfil en Firestore sin duplicados. |
| **RF-06** | Guía interactiva | Temporizador visual de 120 segundos (2 minutos). |
| **RF-07** | Técnica de cepillado | Instrucciones de barrido divididas en 4 zonas de 30 segundos. |
| **RF-08** | Evidencia mediante cámara | Foto real aleatoria durante sesión activa; si se niega permiso, guarda como sin_evidencia. |
| **RF-26** | Panel del apoderado | Visualizar perfil infantil, resumen e historial de sesiones propias. |

## Fuera de Alcance
Escaneo de alimentos, evaluación nutricional, citas odontológicas, pagos, notificaciones push, sincronización offline avanzada, web e iOS.