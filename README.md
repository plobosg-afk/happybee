# HappyBee - MVP MÃ³vil de Higiene Bucal Infantil

AplicaciÃ³n mÃ³vil en Flutter y Firebase para fomentar el cepillado dental en niÃ±os de 7 a 12 aÃ±os, con seguimiento para sus apoderados (CP-430-0 Desarrollo de Aplicaciones MÃ³viles - CEDUC UCN).

## Alcance Funcional (MVP)
- **RF-01 / RF-02:** Registro, login y logout de apoderados con Firebase Authentication.
- **RF-03:** CRUD de perfil infantil (7-12 aÃ±os) en Cloud Firestore.
- **RF-05 / RF-06 / RF-07:** SesiÃ³n guiada de 2 minutos (120s) en 4 zonas bucales con tÃ©cnica de barrido.
- **RF-08:** Captura fotogrÃ¡fica real y aleatoria durante sesiÃ³n activa con subida a Firebase Storage (y respaldo sin evidencia si se deniega permiso).
- **RF-26:** Panel del apoderado con historial de sesiones.

## InstalaciÃ³n
1. Clonar: git clone https://github.com/plobosg-afk/happybee.git
2. Instalar dependencias: flutter pub get
3. Configurar Firebase localmente: ubicar google-services.json en android/app/ y ejecutar flutterfire configure.
4. Ejecutar en dispositivo Android fÃ­sico: flutter run

## DistribuciÃ³n
- VersiÃ³n: v1.0.0 (APK release adjunto en GitHub Releases).