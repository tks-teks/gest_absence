<?php require_once APP_ROOT . '/app/views/layouts/header.php'; ?>

<main class="main-content">
    <div class="container">
        <section class="hero">
            <h2>Bienvenue sur le système de gestion d'absence</h2>
            <p>Gérez efficacement les présences et absences des étudiants</p>
        </section>

        <section class="features">
            <div class="feature-grid">
                <div class="feature-card">
                    <div class="feature-icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                            <circle cx="9" cy="7" r="4"></circle>
                            <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                            <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                        </svg>
                    </div>
                    <h3>Gestion des Étudiants</h3>
                    <p>Enregistrez et gérez les informations des étudiants par spécialité</p>
                    <a href="<?php echo BASE_URL; ?>?page=etudiants" class="btn">Accéder</a>
                </div>

                <div class="feature-card">
                    <div class="feature-icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"></path>
                            <path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"></path>
                        </svg>
                    </div>
                    <h3>Cours & Séances</h3>
                    <p>Planifiez les cours et organisez les séances d'enseignement</p>
                    <a href="<?php echo BASE_URL; ?>?page=cours" class="btn">Accéder</a>
                </div>

                <div class="feature-card">
                    <div class="feature-icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M9 11l3 3L22 4"></path>
                            <path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"></path>
                        </svg>
                    </div>
                    <h3>Suivi des Présences</h3>
                    <p>Enregistrez les présences et gérez les absences justifiées</p>
                    <a href="<?php echo BASE_URL; ?>?page=presences" class="btn">Accéder</a>
                </div>

                <div class="feature-card">
                    <div class="feature-icon">
                        <svg width="50" height="50" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect>
                            <line x1="16" y1="2" x2="16" y2="6"></line>
                            <line x1="8" y1="2" x2="8" y2="6"></line>
                            <line x1="3" y1="10" x2="21" y2="10"></line>
                        </svg>
                    </div>
                    <h3>Plages Horaires</h3>
                    <p>Définissez les créneaux horaires pour les différentes séances</p>
                    <a href="<?php echo BASE_URL; ?>?page=plages" class="btn">Accéder</a>
                </div>
            </div>
        </section>

        <section class="stats">
            <h2>Statistiques</h2>
            <div class="stats-grid">
                <div class="stat-card">
                    <h4>Étudiants</h4>
                    <p class="stat-number">0</p>
                </div>
                <div class="stat-card">
                    <h4>Cours</h4>
                    <p class="stat-number">3</p>
                </div>
                <div class="stat-card">
                    <h4>Séances</h4>
                    <p class="stat-number">0</p>
                </div>
                <div class="stat-card">
                    <h4>Présences</h4>
                    <p class="stat-number">0</p>
                </div>
            </div>
        </section>
    </div>
</main>

<?php require_once APP_ROOT . '/app/views/layouts/footer.php'; ?>
