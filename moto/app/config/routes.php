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
}, [new AuthMiddleware()]);