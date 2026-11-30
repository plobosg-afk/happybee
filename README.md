# HappyBee - MVP Móvil de Higiene Bucal Infantil

Aplicación móvil en Flutter y Firebase para fomentar el cepillado dental en niños de 7 a 12 años, con seguimiento para sus apoderados (CP-430-0 Desarrollo de Aplicaciones Móviles - CEDUC UCN).

## Alcance Funcional (MVP)
- **RF-01 / RF-02:** Registro, login y logout de apoderados con Firebase Authentication.
- **RF-03:** CRUD de perfil infantil (7-12 años) en Cloud Firestore.
- **RF-05 / RF-06 / RF-07:** Sesión guiada de 2 minutos (120s) en 4 zonas bucales con técnica de barrido.
- **RF-08:** Captura fotográfica real y aleatoria durante sesión activa con subida a Firebase Storage (y respaldo sin evidencia si se deniega permiso).
- **RF-26:** Panel del apoderado con historial de sesiones.

## Instalación
1. Clonar: git clone https://github.com/plobosg-afk/happybee.git
2. Instalar dependencias: flutter pub get
3. Configurar Firebase localmente: ubicar google-services.json en android/app/ y ejecutar flutterfire configure.
4. Ejecutar en dispositivo Android físico: flutter run

## Distribución
- Versión: v1.0.0 (APK release adjunto en GitHub Releases).