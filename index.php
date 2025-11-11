<?php
/**
 * Point d'entrée de l'application
 * Routeur simple pour gérer les requêtes
 */

require_once 'config/config.php';

// Récupérer la page demandée
$page = isset($_GET['page']) ? $_GET['page'] : 'home';

// Routage simple
switch ($page) {
    case 'home':
    case '':
        $controller = new HomeController();
        $controller->index();
        break;

    case 'etudiants':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Étudiants - yomesfans";
        break;

    case 'cours':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Cours - À venir";
        break;

    case 'seances':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Séances - À venir";
        break;

    case 'presences':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Présences - À venir";
        break;

    case 'plages':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Plages Horaires - À venir";
        break;

    case 'login':
        // TODO: À implémenter dans les prochaines étapes
        echo "Page Connexion - À venir";
        break;

    default:
        // Page 404
        http_response_code(404);
        echo "<h1>404 - Page non trouvée</h1>";
        break;
}
