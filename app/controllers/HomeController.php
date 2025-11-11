<?php
/**
 * Contrôleur pour la page d'accueil
 */
class HomeController {

    /**
     * Affiche la page d'accueil
     */
    public function index() {
        $pageTitle = "Accueil - " . APP_NAME;
        require_once APP_ROOT . '/app/views/home/index.php';
    }
}
