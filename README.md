# VSmart

VSmart est une application d'assistance destinée principalement aux personnes malvoyantes.

Le projet associe un boîtier ESP32 équipé d'une caméra, une application mobile Flutter et un backend monolithique développé avec Dart et Serverpod.

## Structure du dépôt

```text
vsmart/
├── vsmart_server/   # Backend Dart / Serverpod
├── vsmart_client/   # Client Dart généré pour communiquer avec le backend
├── vsmart_flutter/  # Application mobile Flutter
├── docs/            # Documentation sécurité et exploitation
└── pubspec.yaml     # Workspace Dart
```

## Composants

### Application Flutter

L'application mobile se trouve dans `vsmart_flutter/`.

### Backend Serverpod

Le backend se trouve dans `vsmart_server/`.

Technologies principales :

- Dart 3
- Serverpod 4.1.2
- PostgreSQL embarqué Serverpod
- Serverpod Auth IDP
- API de génération de code Serverpod

Modules disponibles :

- `auth` : profils utilisateur et rôles
- `devices` : boîtiers, appairage et heartbeat
- `tutors` : invitations, relations et permissions
- `geolocation` : positions et historique GPS
- `alerts` : alertes et anti-spam
- `messaging` : conversations avec utilisateur ou IA
- `media` : métadonnées des images et fichiers audio
- `admin` : statistiques et journal d'activité

## Prérequis

- Windows 10/11
- Dart SDK compatible avec le workspace
- Serverpod CLI 4.1.2
- PostgreSQL géré par l'environnement Serverpod
- Git

Docker n'est pas utilisé par ce projet.

## Installation

Depuis la racine du dépôt :

```powershell
dart pub get
```

Installer les dépendances du workspace peut également être effectué depuis chaque package :

```powershell
cd vsmart_server
dart pub get
```

## Génération du code Serverpod

Après une modification des fichiers `*.spy.yaml` ou des endpoints, exécuter depuis `vsmart_server` :

```powershell
serverpod generate
```

Si le modèle de données a changé, créer une migration :

```powershell
serverpod create-migration
```

Puis appliquer les migrations :

```powershell
dart run bin/main.dart --apply-migrations
```

## Démarrage du backend

Depuis `vsmart_server` :

```powershell
dart run bin/main.dart --apply-migrations
```

En environnement de développement, le serveur écoute normalement sur :

```text
http://localhost:8082
```

## Tests

Exécuter tous les tests d'intégration du backend depuis `vsmart_server` :

```powershell
dart test test/integration
```

La suite couvre notamment :

- Les accès authentifiés et interdits
- Le heartbeat des boîtiers
- Les relations tutor-utilisateur
- Les permissions de géolocalisation
- L'anti-spam des alertes
- L'isolation des conversations
- La séparation des messages destinés à l'utilisateur et à l'IA
- Les autorisations sur les médias
- Les endpoints administrateurs

## Configuration

Les configurations du serveur sont disponibles dans :

```text
vsmart_server/config/
```

Ne versionnez pas les secrets réels. Utilisez les fichiers de configuration et les variables d'environnement de l'environnement de déploiement.

## Sécurité

Les principaux contrôles implémentés sont :

- Authentification avec Serverpod Auth IDP
- Vérification des identités côté serveur
- Contrôle des rôles utilisateur, tuteur et administrateur
- Autorisation basée sur les relations tutorales actives
- Vérification des permissions à chaque ressource sensible
- Hachage SHA-256 des secrets d'appairage
- Validation des coordonnées GPS et des horodatages
- Dédoublonnage des positions synchronisées
- Conservation de la géolocalisation limitée à 30 jours
- Protection des alertes contre les créations répétitives
- Isolation des conversations et des messages
- Séparation stricte des destinataires `user` et `ai`
- Validation des types MIME et des tailles de fichiers multimédias
- Accès administrateur limité et journalisation des opérations sensibles

Pour les procédures détaillées, consulter :

- [Rapport de sécurité](docs/SECURITY.md)
- [Sauvegarde et restauration](docs/BACKUP_RECOVERY.md)
- [Réponse aux incidents](docs/INCIDENT_RESPONSE.md)
- [Checklist de sécurité](docs/CHECKLIST.md)

## Périmètre exclu

Ce dépôt backend ne développe pas :

- Le firmware ESP32
- Le traitement des images par l'IA
- La reconnaissance vocale
- Les modèles ou fonctionnalités d'IA
- Les traitements binaires d'upload des médias

## Convention Git

Créer des commits cohérents par fonctionnalité ou module. Ne poussez pas directement les secrets, fichiers locaux ou sorties de compilation.

Avant un commit :

```powershell
dart format .
dart test test/integration
git diff --check
```
## Technologies

- Dart 3
- Serverpod 4.1.2
- PostgreSQL embarqué Serverpod
- Serverpod Auth IDP
- Application Flutter
- Git

Docker n'est pas utilisé par ce projet.