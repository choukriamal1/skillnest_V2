<?php

$serveur = "db";
$utilisateur = "root";
$motdepasse = "root";
$base = "skillnest";

try {
    $pdo = new PDO(
        "mysql:host=$serveur;dbname=$base;charset=utf8mb4",
        $utilisateur, 
        $motdepasse, 
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]
    );
} catch (PDOException $e) {
    exit('Service indisponible, réessayez plus tard.');
}


//try catch pour gerer les erreur de connexion 
// - PDO::ERRMODE_EXCEPTION permet de détecter les erreurs SQL sous forme d'exceptions.
// - PDO::FETCH_ASSOC permet de récupérer les résultats sous forme de tableaux associatifs.

