<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo isset($pageTitle) ? $pageTitle : APP_NAME; ?></title>
    <link rel="stylesheet" href="<?php echo BASE_URL; ?>public/css/style.css">
</head>
<body>
    <nav class="navbar">
        <div class="container">
            <div class="nav-brand">
                <h1><?php echo APP_NAME; ?></h1>
            </div>
            <ul class="nav-menu">
                <li><a href="<?php echo BASE_URL; ?>">Accueil</a></li>
                <li><a href="<?php echo BASE_URL; ?>?page=etudiants">Étudiants</a></li>
                <li><a href="<?php echo BASE_URL; ?>?page=cours">Cours</a></li>
                <li><a href="<?php echo BASE_URL; ?>?page=seances">Séances</a></li>
                <li><a href="<?php echo BASE_URL; ?>?page=presences">Présences</a></li>
                <li><a href="<?php echo BASE_URL; ?>?page=login" class="btn-login">Connexion</a></li>
            </ul>
        </div>
    </nav>
