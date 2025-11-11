# Gestion d'Absence - Système de Gestion des Présences Étudiants

Projet PHP avec architecture MVC simple pour la gestion des absences et présences des étudiants.

## Structure du Projet

```
gest_absence/
├── app/
│   ├── controllers/        # Contrôleurs MVC
│   │   └── HomeController.php
│   ├── models/            # Modèles (à venir)
│   └── views/             # Vues
│       ├── layouts/
│       │   ├── header.php
│       │   └── footer.php
│       └── home/
│           └── index.php
├── config/                # Configuration
│   ├── config.php        # Configuration générale
│   └── database.php      # Configuration BDD
├── database/             # Scripts SQL
│   ├── gest_absence.sql  # Script de création BDD
│   └── README.md
├── public/               # Ressources publiques
│   ├── css/
│   │   └── style.css
│   ├── js/
│   └── images/
├── index.php            # Point d'entrée
├── .htaccess            # Configuration Apache
└── README.md
```

## Installation

### Étape 1 : Importer la base de données

1. Démarrez WAMP/XAMPP
2. Ouvrez phpMyAdmin (http://localhost/phpmyadmin)
3. Importez le fichier `database/gest_absence.sql`

### Étape 2 : Configuration

Modifiez `config/database.php` si nécessaire :
```php
define('DB_HOST', 'localhost');
define('DB_NAME', 'gest_absence');
define('DB_USER', 'root');
define('DB_PASS', '');
```

### Étape 3 : Accéder à l'application

Ouvrez votre navigateur : http://localhost/gest_absence/

## Fonctionnalités

### Étape 1 - Terminée ✓
- [x] Base de données créée
- [x] Tables : utilisateurs, cours, specialite, etudiant, plage_horaire, seance, presence
- [x] Données de test

### Étape 2 - Terminée ✓
- [x] Structure MVC mise en place
- [x] Menu d'accueil fonctionnel
- [x] Navigation de base
- [x] Design responsive

### À venir
- [ ] Gestion des utilisateurs et authentification
- [ ] CRUD Étudiants
- [ ] CRUD Cours
- [ ] Gestion des séances
- [ ] Enregistrement des présences
- [ ] Rapports et statistiques

## Technologies

- PHP 7.4+
- MySQL 5.7+
- Architecture MVC
- PDO pour la base de données
- CSS3 responsive

## Compte de Test

**Administrateur:**
- Email: admin@gest-absence.com
- Mot de passe: admin123

## Auteur

Projet de gestion d'absence - 2025
