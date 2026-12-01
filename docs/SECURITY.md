# Rapport de securite du backend VSmart

## Perimetre

Ce rapport couvre le backend Serverpod du monorepo. Il inclut les modules auth, devices, tutors, geolocation, alerts, messaging, media et admin. Les composants Flutter, l'IA et le firmware ESP32 ne sont pas implantes dans ce rapport.

## Architecture de controle

Chaque endpoint sensible derive l'identite de `Session.authenticated`, charge le profil Serverpod correspondant puis applique les controles de ressource.

Les boitiers peuvent utiliser le secret d'appairage SHA-256 pour le heartbeat. Les appels authentifies des utilisateurs sont verifies contre le proprietaire du boitier.

Les tuteurs ne doivent jamais etre autorises par leur seul role. Ils exigent une relation `active` et la permission associee.

| Module | Controle principal |
|---|---|
| auth | Identite authentifiee pour le profil |
| devices | Proprietaire pour les operations utilisateur ; secret pour le heartbeat ESP32 |
| tutors | Invitation, activation explicite, relation active, permissions denieses par defaut |
| geolocation | Proprietaire ou tutor actif avec canViewLocation |
| alerts | Proprietaire ou admin pour resolution ; tutor actif avec canReceiveAlerts |
| messaging | Appartenance a la conversation ; canMessage ; recipientType separe |
| media | Proprietaire ou tutor actif avec canViewImages ; MIME et taille limites |
| admin | Role admin obligatoire |

## Matrice des roles

| Action | user | tutor | admin |
|---|---|---|---|
| Gerer son profil | Oui | Oui | Oui |
| Gerer ses boitiers | Propriete uniquement | Non | Selon endpoint administratif |
| Creer une relation | Non | Invitation uniquement | Selon implementation future |
| Activer une relation | Invitee uniquement | Non | Non |
| Modifier les permissions | Personne suivie uniquement | Non | Non |
| Voir sa geolocalisation | Oui | Via relation | Selon endpoint administratif |
| Voir les positions d'un autre | Non | Relation active + permission | Selon endpoint administratif |
| Resoudre une alerte | Propriete uniquement | Non | Oui |
| Lire les messages | Participants uniquement | Participant + relation active | Selon endpoint administratif |
| Gerer les medias | Propriete uniquement | Relation active + permission | Selon endpoint administratif |
| Lire les statistiques | Non | Non | Oui |

## Protections implementees

- Secret d'appairage de 32 octets, transmis une seule fois et conserve sous forme de SHA-256.
- Heartbeat: secret ou session utilisateur proprietaire.
- Geolocalisation: coordonnees, horodatage, precision, syncId unique et historique de 30 jours.
- Alertes: types/severites valides, anti-spam de 60 secondes et resolution autorisee.
- Messagerie: sender authentifie, conversations isolees, canMessage et exclusion des messages IA des lectures.
- Medias: metadonnees uniquement, tailles limitees et MIME autorises.
- Administration: role verifie, statistiques restreintes et ActivityLog.

## Risques residuels

1. La gestion du role tutor reste auto-attribuable via createProfile; la relation reste requise avant toute ressource sensible.
2. Aucun rate limiting serveur ou Web Application Firewall n'est implementé dans le depot.
3. Les secrets d'appairage necessitent une rotation/revocation operationnelle lors d'une compromission.
4. La retention GPS est actuellement fixée à 30 jours; un choix utilisateur de 7 jours, 90 jours, 6 mois ou 1 an necessite une decision produit.
5. Le login, les sessions, MFA et le stockage de jetons doivent etre testes dans l'infrastructure de production.
6. Les sauvegardes PostgreSQL, leur chiffrement et leur restauration ne sont pas automatises dans ce depot.
7. Aucun event bus externe n'est implementé pour une integration IoT/IA hors perimetre.

## Criteres de validation

- Generation Serverpod 4.1.2 reussie.
- Migrations appliquees.
- Serveur demarre sur HTTP 8082 en developpement.
- Suite d'intégration: 27 tests au total, incluant les modules metier securises.
