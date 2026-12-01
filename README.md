# VSmart

VSmart est une application d'assistance destinée principalement aux personnes malvoyantes.

Le projet associe un boîtier ESP32 équipé d'une caméra, une application mobile Flutter et un backend monolithique développé avec Dart et Serverpod.

## Structure du dépôt

```text
vsmart/
├── vsmart_server/   # Backend Dart / Serverpod
├── vsmart_client/   # Client Dart généré
├── vsmart_flutter/  # Application mobile Flutter
├── docs/            # Documentation sécurité et exploitation
└── pubspec.yaml     # Workspace Dart
```

## Technologies

- Dart 3
- Serverpod 4.1.2
- PostgreSQL embarqué Serverpod
- Serverpod Auth IDP
- Application Flutter
- Git

Docker n'est pas utilisé par ce projet.

## Modules backend

- auth : profils utilisateur et rôles
- devices : boîtiers, appairage et heartbeat
- tutors : invitations, relations et permissions
- geolocation : positions GPS et historique
- alerts : alertes et protection anti-spam
- messaging : conversations et séparation des destinataires
- media : métadonnées des médias
- admin : statistiques et journaux d'activité

## Prérequis

- Windows 10/11
- Dart SDK compatible
- Serverpod CLI 4.1.2
- PostgreSQL géré par Serverpod
- Git

## Installation

Depuis la racine du dépôt :

dart pub get

Depuis vsmart_server :

cd vsmart_server
dart pub get

## Génération du backend

Après toute modification des modèles ou endpoints :

serverpod generate

Si le modèle de données a changé :

serverpod create-migration
dart run bin/main.dart --apply-migrations

## Démarrage du backend

Depuis vsmart_server :

dart run bin/main.dart --apply-migrations

Serveur de développement :

http://localhost:8082

## Tests

Depuis vsmart_server :

dart test test/integration

Les tests couvrent notamment :

- Le heartbeat des boîtiers
- Les relations tutor-utilisateur
- Les permissions de géolocalisation
- L'anti-spam des alertes
- L'isolation des conversations
- La séparation des messages utilisateur et IA
- Les autorisations sur les médias
- Les endpoints administrateurs

## Configuration

Les configurations Serverpod se trouvent dans :

vsmart_server/config/

Ne versionnez pas les secrets réels. Utilisez les configurations propres à chaque environnement.

## Sécurité

Principaux contrôles :

- Authentification Serverpod Auth IDP
- Vérification des identités côté serveur
- Contrôle des rôles user, tutor et admin
- Relations actives obligatoires pour les tuteurs
- Vérification des permissions à chaque ressource sensible
- Secrets d'appairage hachés avec SHA-256
- Validation des coordonnées GPS
- Dédoublonnage des synchronisations
- Conservation de l'historique GPS limitée à 30 jours
- Protection anti-spam des alertes
- Isolation des conversations
- Séparation stricte des destinataires user et ai
- Validation MIME et taille des médias
- Endpoints administrateurs protégés
- Journalisation des opérations sensibles

Documentation :

- Rapport de sécurité : docs/SECURITY.md
- Sauvegarde et restauration : docs/BACKUP_RECOVERY.md
- Réponse aux incidents : docs/INCIDENT_RESPONSE.md
- Checklist de sécurité : docs/CHECKLIST.md

## Périmètre exclu

- Firmware ESP32
- Traitements d'images par l'IA
- Reconnaissance vocale
- Développement IA
- Upload binaire des médias

## Avant un commit

dart format .
dart test test/integration
git diff --check
