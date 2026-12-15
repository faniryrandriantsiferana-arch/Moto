<?php
use App\Controllers\AuthController;
use App\Controllers\EtudiantController;
use App\Middlewares\AuthMiddleware;

// Publiques
Flight::route('GET /login',   [AuthController::class, 'showLogin']);
Flight::route('POST /login',  [AuthController::class, 'login']);
Flight::route('GET /logout',  [AuthController::class, 'logout']);

// Protégées (connexion requise)
Flight::group('', function () {
    // temporaire : pas de base de données pour l'instant
    Flight::route('GET /', function () {
        Flight::render('liste');
    });
    // à remettre quand les tables seront prêtes :
    // Flight::route('GET /', [EtudiantController::class, 'index']);

    Flight::route('GET /etudiant/@id:[0-9]+',   [EtudiantController::class, 'show']);
    Flight::route('GET /formulaire', function () {
        Flight::render('formulaire');
    });
    Flight::route('GET /test-db', function () {
        $db = Flight::db();
        Flight::render('test_db', [
            'motoUn' => (new MotoModel($db))->find(1),
            'tables' => [
                'moto'              => (new MotoModel($db))->findAll(),
                'livreur'           => (new LivreurModel($db))->findAll(),
                'depot'             => (new DepotModel($db))->findAll(),
                'zone'              => (new ZoneModel($db))->findAll(),
                'trajet'            => (new TrajetModel($db))->findAll(),
                'tournee'           => (new TourneeModel($db))->findAll(),
                'panne'             => (new PanneModel($db))->findAll(),
                'versement_minimum' => (new VersementMinimumModel($db))->findAll(),
                'parametre_salaire' => (new ParametreSalaireModel($db))->findAll(),
            ],
        ]);
    });
}, [new AuthMiddleware()]);
