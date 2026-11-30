# Modelo de Datos y Reglas de Seguridad - Firebase

## Colecciones Cloud Firestore
- users/{uid}: nombre, email, rol ("apoderado").
- children/{childId}: apoderadoUid, nombre, edad (7-12), avatar.
- brushing_sessions/{sessionId}: childId, apoderadoUid, fecha, duracion, estado, evidenciaUrl, estadoEvidencia.

## Firestore Security Rules
    rules_version = '2';
    service cloud.firestore {
      match /databases/{database}/documents {
        match /users/{userId} {
          allow read, write: if request.auth != null && request.auth.uid == userId;
        }
        match /children/{childId} {
          allow create: if request.auth != null && request.resource.data.apoderadoUid == request.auth.uid;
          allow read, update, delete: if request.auth != null && resource.data.apoderadoUid == request.auth.uid;
        }
        match /brushing_sessions/{sessionId} {
          allow create: if request.auth != null && request.resource.data.apoderadoUid == request.auth.uid;
          allow read, update, delete: if request.auth != null && resource.data.apoderadoUid == request.auth.uid;
        }
      }
    }

## Storage Security Rules
    rules_version = '2';
    service firebase.storage {
      match /b/{bucket}/o {
        match /evidences/{apoderadoUid}/{allPaths=**} {
          allow read, write: if request.auth != null && request.auth.uid == apoderadoUid;
        }
      }
    }