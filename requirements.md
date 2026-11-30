# Requerimientos del Sistema - HappyBee MVP

| ID | Funcionalidad | Resultado MÃ­nimo Verificable |
| :--- | :--- | :--- |
| **RF-01 / RF-02** | Usuarios y autenticaciÃ³n | Registro, login y logout con Firebase Auth (solo rol apoderado). |
| **RF-03** | Perfil infantil | Crear, consultar y actualizar perfil infantil (7-12 aÃ±os) asociado al apoderadoUid. |
| **RF-05** | Registro de cepillado | Guardar fecha, hora, duraciÃ³n, estado y perfil en Firestore sin duplicados. |
| **RF-06** | GuÃ­a interactiva | Temporizador visual de 120 segundos (2 minutos). |
| **RF-07** | TÃ©cnica de cepillado | Instrucciones de barrido divididas en 4 zonas de 30 segundos. |
| **RF-08** | Evidencia mediante cÃ¡mara | Foto real aleatoria durante sesiÃ³n activa; si se niega permiso, guarda como sin_evidencia. |
| **RF-26** | Panel del apoderado | Visualizar perfil infantil, resumen e historial de sesiones propias. |

## Fuera de Alcance
Escaneo de alimentos, evaluaciÃ³n nutricional, citas odontolÃ³gicas, pagos, notificaciones push, sincronizaciÃ³n offline avanzada, web e iOS.