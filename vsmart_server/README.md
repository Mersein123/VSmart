# VSmart Server

Backend Serverpod 4.1.2 de VSmart.

## Demarrage

Depuis `vsmart_server` :

```powershell
dart run bin/main.dart --apply-migrations
```

Environnement de test :

```powershell
dart test test/integration
```

Generation apres toute modification des fichiers `*.spy.yaml` ou des endpoints :

```powershell
serverpod generate
serverpod create-migration
dart run bin/main.dart --apply-migrations
```

Ne lancez pas Docker pour ce projet.

## Modules

- `auth` : profils et comptes Serverpod Auth IDP.
- `devices` : enregistrement, appairage et heartbeat.
- `tutors` : invitations, relations actives et permissions.
- `geolocation` : historique GPS, dedoublonnage et suppression.
- `alerts` : creation, notification et resolution.
- `messaging` : conversations privees et separation des destinataires user/ai.
- `media` : metadonnees et controle des acces aux medias.
- `admin` : statistiques restreintes et journal d'activite.

## Securite

Les controles sensibles sont verifies cote serveur. La relation tutor-utilisateur doit etre `active` et posseder la permission requise.

Documentation complementaire :

- [Rapport de securite](../docs/SECURITY.md)
- [Sauvegarde et restauration](../docs/BACKUP_RECOVERY.md)
- [Reponse aux incidents](../docs/INCIDENT_RESPONSE.md)
- [Checklist de conformite](../docs/CHECKLIST.md)
