# Base de données - Gestion d'Absence

## Installation

### Méthode 1 : Via phpMyAdmin
1. Ouvrez phpMyAdmin (http://localhost/phpmyadmin)
2. Cliquez sur l'onglet "Importer"
3. Sélectionnez le fichier `gest_absence.sql`
4. Cliquez sur "Exécuter"

### Méthode 2 : Via ligne de commande MySQL
```bash
mysql -u root -p < gest_absence.sql
```

## Structure de la base de données

### Tables principales :
- **utilisateurs** : Gestion des utilisateurs (admin, enseignants, users)
- **specialite** : Liste des spécialités
- **cours** : Liste des cours
- **etudiant** : Informations des étudiants
- **plage_horaire** : Créneaux horaires
- **seance** : Séances de cours
- **presence** : Enregistrement des présences/absences

## Données de test

Un utilisateur admin par défaut est créé :
- Email : admin@gest-absence.com
- Mot de passe : admin123

2 enseignants sont également créés avec le même mot de passe.

## Configuration

Modifiez le fichier `config/database.php` si nécessaire pour adapter les paramètres de connexion.
