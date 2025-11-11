<?php
/**
 * Configuration générale de l'application
 */

// Démarrer la session
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

// Constantes de l'application
define('APP_NAME', 'Gestion d\'Absence');
define('BASE_URL', 'http://localhost/gest_absence/');
define('APP_ROOT', dirname(__DIR__));

// Timezone
date_default_timezone_set('Africa/Dakar');

// Gestion des erreurs (à désactiver en production)
error_reporting(E_ALL);
ini_set('display_errors', 1);

// Inclusion de la configuration de la base de données
require_once APP_ROOT . '/config/database.php';

/**
 * Autoloader simple pour les classes
 */
spl_autoload_register(function ($class) {
    $paths = [
        APP_ROOT . '/app/controllers/' . $class . '.php',
        APP_ROOT . '/app/models/' . $class . '.php',
    ];

    foreach ($paths as $path) {
        if (file_exists($path)) {
            require_once $path;
            return;
        }
    }
});
