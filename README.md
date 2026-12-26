# 📚 SkillNest V2 — Cahier de révision et de maîtrise

> **Du terminal au navigateur : apprendre, comprendre et maîtriser SQL, MySQL, Docker, PHP et PDO à travers un projet réel.**

---

# 📑 SOMMAIRE

1. [Présentation du projet](#1--présentation-du-projet)
2. [Technologies utilisées](#2--technologies-utilisées)
3. [Conception : UML et ERD](#3--conception-uml-et-erd)
4. [Docker et Docker Compose](#4--docker-et-docker-compose)
5. [MySQL et conception des tables](#5--mysql-et-conception-des-tables)
6. [Les contraintes SQL](#6--les-contraintes-sql)
7. [Manipulation des données CRUD](#7--manipulation-des-données-crud)
8. [Les requêtes SQL multi-tables](#8--les-requêtes-sql-multi-tables)
9. [Agrégation et statistiques SQL](#9--agrégation-et-statistiques-sql)
10. [Normalisation des données](#10--normalisation-des-données)
11. [Les bases de PHP](#11--les-bases-de-php)
12. [Connexion à MySQL avec PDO](#12--connexion-à-mysql-avec-pdo)
13. [Afficher les cours avec PHP](#13--afficher-les-cours-avec-php)
14. [GET et filtrage des formations](#14--get-et-filtrage-des-formations)
15. [POST et création d'un compte](#15--post-et-création-dun-compte)
16. [Sécurité en PHP](#16--sécurité-en-php)
17. [Gestion des erreurs](#17--gestion-des-erreurs)
18. [Git et GitHub](#18--git-et-github)
19. [Commandes à mémoriser](#19--commandes-à-mémoriser)
20. [Quiz et auto-évaluation](#20--quiz-et-auto-évaluation)

---

# 1. 🎯 Présentation du projet

## 1.1 Qu'est-ce que SkillNest ?

SkillNest est une plateforme de formation en ligne qui permet aux visiteurs de découvrir des formations et aux apprenants de suivre leur progression.

### Les fonctionnalités

- Consulter les formations publiées.
- Filtrer les formations par catégorie.
- Créer un compte.
- Se connecter.
- S'inscrire à une formation.
- Consulter les leçons.
- Suivre sa progression.
- Permettre à l'administrateur de gérer les cours.

## 1.2 Évolution entre V1 et V2

| SkillNest V1            | SkillNest V2              |
| ----------------------- | ------------------------- |
| Gestion des catégories  | Gestion des utilisateurs  |
| Gestion des cours       | Gestion des leçons        |
| Catalogue de formations | Gestion des inscriptions  |
| Requêtes SQL simples    | Requêtes SQL multi-tables |
| Base de données MySQL   | PHP avec PDO              |
| —                       | Docker Compose            |

## 1.3 Objectif pédagogique

Ce projet permet de comprendre comment construire une application web :

1. Concevoir la structure de l'application.
2. Organiser les données dans une base relationnelle.
3. Configurer l'environnement avec Docker.
4. Écrire des requêtes SQL.
5. Connecter PHP à MySQL.
6. Récupérer et afficher les données.
7. Traiter les formulaires.
8. Sécuriser les informations.

---

# 2. 🛠️ Technologies utilisées

| Technologie    | Utilité                             |
| -------------- | ----------------------------------- |
| HTML           | Structure des pages web             |
| CSS            | Mise en forme                       |
| Tailwind CSS   | Framework CSS                       |
| PHP            | Traitement côté serveur             |
| MySQL          | Gestion de la base de données       |
| SQL            | Manipulation des données            |
| PDO            | Connexion PHP / MySQL               |
| Docker         | Exécution des environnements isolés |
| Docker Compose | Gestion de plusieurs conteneurs     |
| Git            | Gestion des versions                |
| GitHub         | Hébergement du code                 |
| PlantUML       | Diagrammes UML                      |
| draw\.io       | Diagrammes ERD                      |

### Comment les technologies communiquent-elles ?

- HTML affiche les formulaires et les informations.
- PHP récupère les données envoyées par le navigateur.
- PDO permet à PHP de communiquer avec MySQL.
- MySQL stocke les informations.
- Docker permet de faire fonctionner l'environnement.

---

# 3. 📐 Conception : UML et ERD

Avant de coder, il faut comprendre ce que l'application doit faire et comment organiser ses données.

## 3.1 Diagramme UML — Cas d'utilisation

Un diagramme de cas d'utilisation représente les fonctionnalités d'une application et les acteurs qui peuvent les utiliser.

### Les acteurs de SkillNest

| Acteur         | Rôle                                      |
| -------------- | ----------------------------------------- |
| Visiteur       | Découvrir les cours et créer un compte    |
| Apprenant      | S'inscrire aux cours et suivre les leçons |
| Administrateur | Gérer les cours                           |

### Les relations UML

**Association :**

Relie un acteur à une fonctionnalité.

**`<<include>>` :**

Une fonctionnalité inclut obligatoirement une autre fonctionnalité.

Exemple : une action nécessitant obligatoirement une authentification peut inclure le cas d'utilisation « Se connecter ».

**`<<extend>>` :**

Une fonctionnalité complète une autre dans certaines conditions.

Exemple : afficher un message d'erreur peut étendre un scénario d'inscription.

### Exemple PlantUML

```plantuml
@startuml

left to right direction

actor visiteur
actor apprenant
actor administrateur

rectangle SkillNest {

    visiteur --> (Voir les cours publiés)
    visiteur --> (Filtrer les cours)
    visiteur --> (Créer un compte)

    apprenant --> (Se connecter)
    apprenant --> (Voir les cours)
    apprenant --> (S'inscrire à un cours)
    apprenant --> (Suivre les leçons)

    administrateur --> (Ajouter un cours)
    administrateur --> (Modifier un cours)

    (S'inscrire à un cours) ..> (Se connecter) : <<include>>

}

@enduml
```

## 3.2 Diagramme ERD — Entité-Association

L'ERD représente la structure de la base de données.

Il montre :

- Les tables.
- Les attributs.
- Les clés primaires (PK).
- Les clés étrangères (FK).
- Les relations et cardinalités.

### Les tables de SkillNest

| Table       | Description                 |
| ----------- | --------------------------- |
| categories  | Catégories des formations   |
| courses     | Formations disponibles      |
| users       | Comptes des utilisateurs    |
| lessons     | Leçons des formations       |
| enrollments | Inscriptions des apprenants |

### Les cardinalités

**1\:N — One to Many**

Une catégorie peut avoir plusieurs cours.

Un cours peut avoir plusieurs leçons.

**N\:N — Many to Many**

Un utilisateur peut s'inscrire à plusieurs cours et un cours peut avoir plusieurs utilisateurs.

Pour représenter cette relation, nous utilisons la table intermédiaire `enrollments`.

### Exemple ERD en Mermaid

```mermaid
erDiagram
    categories ||--o{ courses : contient
    courses ||--o{ lessons : possede
    users ||--o{ enrollments : effectue
    courses ||--o{ enrollments : concerne

    categories {
        int id PK
        varchar nom
    }

    courses {
        int id PK
        int categories_id FK
        varchar titre
        decimal prix
    }

    users {
        int id PK
        varchar nom
        varchar email UK
        varchar mot_de_passe
        enum role
    }

    lessons {
        int id PK
        int course_id FK
        varchar titre
        int position
        int duration_minutes
    }

    enrollments {
        int id PK
        int user_id FK
        int course_id FK
        date enrolled_at
        int progress
    }
```

**À retenir :**

- UML = Qui fait quoi ?
- ERD = Comment les données sont-elles organisées ?

---

# 4. 🐳 Docker et Docker Compose

## 4.1 Qu'est-ce que Docker ?

Docker est une technologie qui permet d'exécuter des applications dans des environnements isolés appelés conteneurs.

Un conteneur contient les éléments nécessaires pour faire fonctionner un service.

Dans SkillNest, nous utilisons principalement deux services :

1. PHP-Apache : exécute le code PHP et sert les pages web.
2. MySQL : stocke les données.

## 4.2 Les notions importantes

| Notion         | Définition                                |
| -------------- | ----------------------------------------- |
| Image          | Modèle utilisé pour créer un conteneur    |
| Conteneur      | Instance en cours d'exécution d'une image |
| Dockerfile     | Instructions pour construire une image    |
| Docker Compose | Configure plusieurs services              |
| Volume         | Permet de conserver les données           |
| Port           | Permet d'accéder à un service             |

## 4.3 Dockerfile

Le Dockerfile décrit comment construire l'image de notre environnement PHP-Apache.

Exemple :

```dockerfile
FROM php:8.2-apache

RUN docker-php-ext-install pdo pdo_mysql

WORKDIR /var/www/html
```

Explication :

- `FROM` : image de départ.
- `RUN` : exécute une commande pendant la construction.
- `docker-php-ext-install` : installe des extensions PHP.
- `WORKDIR` : définit le répertoire de travail.

## 4.4 Docker Compose

Le fichier `docker-compose.yml` décrit les services qui doivent fonctionner ensemble.

Dans SkillNest :

- Un service PHP-Apache.
- Un service MySQL.
- Des ports.
- Des volumes.
- Des variables d'environnement.
- Une dépendance entre les services.

## 4.5 Ports de SkillNest

| Service    | Port local | Port conteneur |
| ---------- | ---------: | -------------: |
| PHP-Apache |       8080 |             80 |
| MySQL      |       3307 |           3306 |

Pourquoi deux numéros ?

Le port local permet d'accéder au service depuis notre ordinateur. Le port conteneur correspond au port utilisé à l'intérieur du conteneur.

## 4.6 Volumes et persistance

Un volume permet de conserver les données même après l'arrêt ou la suppression d'un conteneur.

Dans notre projet, nous utilisons un volume nommé :

`skillnest_v2_data`

Les scripts SQL montés dans `/docker-entrypoint-initdb.d/` sont exécutés lors de l'initialisation de la base, généralement au premier démarrage avec un répertoire de données vide.

Attention : modifier `schema.sql` ne réinitialise pas automatiquement une base déjà initialisée.

---

# 5. 🗄️ MySQL et conception des tables

## 5.1 Qu'est-ce qu'une base de données relationnelle ?

Une base relationnelle organise les informations dans des tables.

Une table contient :

- Des colonnes : les propriétés.
- Des lignes : les enregistrements.

Exemple :

| id | nom     | email                                        |
| -: | ------- | -------------------------------------------- |
|  1 | Sara    | [sara@test.com](mailto\:sara@test.com)       |
|  2 | Yassine | [yassine@test.com](mailto\:yassine@test.com) |

Chaque ligne représente un utilisateur.

## 5.2 Les types de données

| Type          | Utilisation                    |
| ------------- | ------------------------------ |
| INT           | Nombre entier                  |
| VARCHAR(n)    | Texte de longueur maximale n   |
| TEXT          | Texte long                     |
| DATE          | Date                           |
| DATETIME      | Date et heure                  |
| TIMESTAMP     | Horodatage                     |
| DECIMAL(10,2) | Nombre décimal précis          |
| ENUM          | Valeur parmi une liste définie |
| BOOLEAN       | Valeur logique                 |

## 5.3 Les instructions principales

```sql
CREATE DATABASE skillnest;

USE skillnest;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL
);
```

Explications :

- `CREATE DATABASE` : crée une base.
- `USE` : sélectionne une base.
- `CREATE TABLE` : crée une table.
- `AUTO_INCREMENT` : génère automatiquement un identifiant.

---

# 6. 🔐 Les contraintes SQL

Une contrainte est une règle imposée aux données.

| Contrainte  | Rôle                          |
| ----------- | ----------------------------- |
| PRIMARY KEY | Identifie chaque ligne        |
| FOREIGN KEY | Relie deux tables             |
| NOT NULL    | Rend une valeur obligatoire   |
| UNIQUE      | Empêche les doublons          |
| DEFAULT     | Définit une valeur par défaut |
| CHECK       | Vérifie une condition         |

## 6.1 Table users

```sql
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role ENUM('apprenant', 'admin')
        DEFAULT 'apprenant',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

Points importants :

- L'email doit être unique.
- Le mot de passe est stocké sous forme de hash.
- Le rôle par défaut est `apprenant`.
- La date est générée automatiquement.

## 6.2 Table lessons

```sql
CREATE TABLE lessons (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    position INT NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),

    UNIQUE(course_id, position),

    FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE CASCADE
);
```

### UNIQUE(course_id, position)

Empêche deux leçons d'avoir la même position dans le même cours.

Exemple :

| course_id | position | Résultat |
| --------: | -------: | -------- |
|         1 |        1 | Accepté  |
|         1 |        2 | Accepté  |
|         1 |        1 | Refusé   |
|         2 |        1 | Accepté  |

La position 1 est autorisée dans un autre cours.

### ON DELETE CASCADE

Quand un cours est supprimé, ses leçons sont supprimées automatiquement.

## 6.3 Table enrollments

```sql
CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    course_id INT NOT NULL,
    enrolled_at DATE DEFAULT (CURRENT_DATE),
    progress INT DEFAULT 0
        CHECK (progress BETWEEN 0 AND 100),

    UNIQUE(user_id, course_id),

    FOREIGN KEY (user_id)
        REFERENCES users(id),

    FOREIGN KEY (course_id)
        REFERENCES courses(id)
        ON DELETE RESTRICT
);
```

### UNIQUE(user_id, course_id)

Empêche un apprenant de s'inscrire deux fois au même cours.

### CHECK(progress BETWEEN 0 AND 100)

La progression doit être comprise entre 0 et 100.

### ON DELETE RESTRICT

Empêche la suppression d'un cours qui possède des inscriptions.

### Différence CASCADE / RESTRICT

| CASCADE                                    | RESTRICT                                      |
| ------------------------------------------ | --------------------------------------------- |
| Supprime automatiquement les données liées | Bloque la suppression du parent               |
| Utilisé pour les leçons                    | Utilisé pour les cours ayant des inscriptions |

---

# 7. ✏️ Manipulation des données — CRUD

CRUD signifie :

- Create : créer.
- Read : lire.
- Update : modifier.
- Delete : supprimer.

## 7.1 INSERT — Ajouter

```sql
INSERT INTO users (nom, email, mot_de_passe)
VALUES ('Sara', 'sara@test.com', 'hash');
```

## 7.2 SELECT — Lire

```sql
SELECT * FROM users;
```

Afficher certaines colonnes :

```sql
SELECT nom, email
FROM users;
```

## 7.3 UPDATE — Modifier

```sql
UPDATE enrollments
SET progress = 50
WHERE id = 1;
```

Attention : sans WHERE, toutes les lignes peuvent être modifiées.

## 7.4 DELETE — Supprimer

```sql
DELETE FROM users
WHERE id = 1;
```

Attention : une suppression peut être refusée si des clés étrangères RESTRICT empêchent l'opération.

---

# 8. 🔗 Les requêtes SQL multi-tables

## 8.1 Pourquoi utiliser JOIN ?

JOIN permet de récupérer des informations provenant de plusieurs tables liées.

Exemple : récupérer le titre d'un cours et le nom de sa catégorie.

### INNER JOIN

```sql
SELECT
    cour.titre,
    cate.nom AS categorie
FROM courses cour
INNER JOIN categories cate
    ON cour.categories_id = cate.id
WHERE cour.etat = 'publie';
```

Explication :

- `FROM` : table principale.
- `INNER JOIN` : jointure entre les tables.
- `ON` : condition de liaison.
- `WHERE` : filtre.
- `AS` : alias.

### LEFT JOIN

LEFT JOIN conserve toutes les lignes de la table située à gauche, même sans correspondance à droite.

```sql
SELECT
    courses.titre,
    enrollments.id
FROM courses
LEFT JOIN enrollments
    ON courses.id = enrollments.course_id;
```

### Différence

| INNER JOIN                        | LEFT JOIN                        |
| --------------------------------- | -------------------------------- |
| Seulement les correspondances     | Toutes les lignes de gauche      |
| Ignore les cours sans inscription | Garde les cours sans inscription |

## 8.2 Les alias

Un alias permet de donner un nom temporaire à une table ou à une colonne.

```sql
SELECT cour.titre
FROM courses AS cour;
```

Ici, `cour` remplace temporairement `courses`.

## 8.3 ORDER BY

Permet de trier les résultats.

```sql
SELECT *
FROM lessons
ORDER BY position ASC;
```

- `ASC` : croissant.
- `DESC` : décroissant.

---

# 9. 📊 Agrégation et statistiques SQL

## 9.1 COUNT()

Compte le nombre de lignes.

```sql
SELECT COUNT(*)
FROM users;
```

## 9.2 SUM()

Additionne des valeurs.

```sql
SELECT SUM(duration_minutes)
FROM lessons;
```

## 9.3 AVG()

Calcule une moyenne.

```sql
SELECT AVG(progress)
FROM enrollments;
```

## 9.4 GROUP BY

Regroupe les lignes selon une colonne.

Exemple : compter les inscriptions par cours.

```sql
SELECT
    course_id,
    COUNT(*) AS total
FROM enrollments
GROUP BY course_id;
```

## 9.5 HAVING

Filtre les groupes après GROUP BY.

Exemple : afficher les apprenants inscrits à au moins deux cours.

```sql
SELECT
    user_id,
    COUNT(*) AS total
FROM enrollments
GROUP BY user_id
HAVING COUNT(*) >= 2;
```

### WHERE ou HAVING ?

| WHERE                 | HAVING                |
| --------------------- | --------------------- |
| Filtre les lignes     | Filtre les groupes    |
| Avant le regroupement | Après le regroupement |

## 9.6 Compter les inscrits par cours, y compris zéro

```sql
SELECT
    courses.titre,
    COUNT(enrollments.id) AS nbr_inscrits
FROM courses
LEFT JOIN enrollments
    ON courses.id = enrollments.course_id
GROUP BY courses.id, courses.titre;
```

Pourquoi `COUNT(enrollments.id)` ?

Un cours sans inscription reste présent dans le résultat du LEFT JOIN. Son identifiant d'inscription est NULL.

`COUNT(enrollments.id)` ignore les valeurs NULL et retourne donc 0.

Attention : `COUNT(*)` compterait la ligne conservée par le LEFT JOIN.

## 9.7 Durée totale des leçons par cours

```sql
SELECT
    courses.titre,
    SUM(lessons.duration_minutes) AS duree_totale
FROM courses
LEFT JOIN lessons
    ON courses.id = lessons.course_id
GROUP BY courses.id, courses.titre;
```

---

# 10. 🧠 Normalisation des données

La normalisation consiste à organiser les données pour limiter les répétitions et éviter les incohérences.

### Exemple SkillNest

Imaginons que nous enregistrions le nombre d'inscrits dans deux endroits :

- `courses.nbr_inscrit`
- `enrollments`

Lorsqu'un apprenant s'inscrit, nous devons modifier les deux endroits.

Si nous oublions de modifier `nbr_inscrit`, les informations ne correspondent plus.

Solution : considérer `enrollments` comme la source réelle des inscriptions et calculer le nombre avec COUNT().

```sql
SELECT COUNT(*)
FROM enrollments
WHERE course_id = 1;
```

**À retenir :** éviter de stocker plusieurs fois une information qui peut être calculée à partir d'une autre table.

---

# 11. 🐘 Les bases de PHP

## 11.1 Qu'est-ce que PHP ?

PHP est un langage exécuté côté serveur.

Il permet de :

- Récupérer les données d'un formulaire.
- Communiquer avec une base de données.
- Traiter les informations.
- Générer du HTML.
- Gérer les sessions et les comptes.

## 11.2 Balises PHP

```php
<?php

echo "Bonjour SkillNest";

?>
```

Pour afficher rapidement une valeur :

```php
<?= $nom ?>
```

C'est l'équivalent de :

```php
<?php echo $nom; ?>
```

## 11.3 Les variables

```php
$nom = "Sara";
$age = 20;
$prix = 150.50;
```

En PHP, une variable commence par `$`.

## 11.4 Les conditions

```php
if ($age >= 18) {

    echo "Majeur";

} else {

    echo "Mineur";

}
```

## 11.5 Les tableaux

```php
$erreurs = [];

$erreurs[] = "Nom obligatoire";
$erreurs[] = "Email invalide";
```

Un tableau associatif :

```php
$utilisateur = [
    'nom' => 'Sara',
    'email' => 'sara@test.com'
];
```

Accéder à une valeur :

```php
echo $utilisateur['nom'];
```

## 11.6 foreach

Permet de parcourir un tableau.

```php
foreach ($erreurs as $erreur) {

    echo $erreur;

}
```

## 11.7 Quelques opérateurs

| Opérateur | Signification                             |    |            |
| --------- | ----------------------------------------- | -- | ---------- |
| `=`       | Affectation                               |    |            |
| `==`      | Comparaison                               |    |            |
| `===`     | Comparaison stricte                       |    |            |
| `!=`      | Différent                                 |    |            |
| `!`       | Négation                                  |    |            |
| `&&`      | ET logique                                |    |            |
| \`        |                                           | \` | OU logique |
| `.`       | Concaténation                             |    |            |
| `??`      | Valeur de remplacement si NULL ou absente |    |            |
| `[]`      | Tableau                                   |    |            |

---

# 12. 🔌 Connexion à MySQL avec PDO

## 12.1 Qu'est-ce que PDO ?

PDO signifie PHP Data Objects.

C'est une interface PHP qui permet de communiquer avec différentes bases de données, dont MySQL.

Dans SkillNest, nous centralisons la connexion dans :

`src/config/database.php`

## 12.2 Exemple de connexion

```php
<?php

$host = 'db';
$dbname = 'skillnest';
$user = 'root';
$password = 'root';

try {

    $pdo = new PDO(
        "mysql:host=$host;dbname=$dbname;charset=utf8mb4",
        $user,
        $password
    );

    $pdo->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );

} catch (PDOException $e) {

    die("Erreur de connexion");

}
```

Les identifiants doivent correspondre à la configuration réelle de Docker Compose.

## 12.3 Explication des éléments

| Élément             | Rôle                         |
| ------------------- | ---------------------------- |
| `new PDO()`         | Crée une connexion           |
| `try`               | Exécute un bloc à surveiller |
| `catch`             | Capture une exception        |
| `PDOException`      | Type d'erreur PDO            |
| `ERRMODE_EXCEPTION` | Active les exceptions PDO    |
| `$pdo`              | Objet de connexion           |

## 12.4 require_once et **DIR**

Dans une page PHP :

```php
require_once __DIR__ . '/config/database.php';
```

- `require_once` : inclut un fichier obligatoire une seule fois.
- `__DIR__` : retourne le chemin du dossier du fichier actuel.
- `.` : concatène deux chaînes.

Pourquoi utiliser cette méthode ?

Pour éviter les erreurs de chemin lorsque plusieurs fichiers sont répartis dans différents dossiers.

---

# 13. 🌐 Afficher les cours avec PHP et PDO

## 13.1 Exécuter une requête

```php
$requete = $pdo->query("
    SELECT titre, prix
    FROM courses
    WHERE etat = 'publie'
");
```

`query()` exécute directement une requête SQL.

## 13.2 fetch()

Récupère une seule ligne.

```php
$cours = $requete->fetch(PDO::FETCH_ASSOC);
```

## 13.3 fetchAll()

Récupère toutes les lignes.

```php
$cours = $requete->fetchAll(PDO::FETCH_ASSOC);
```

### Différence

| fetch()                     | fetchAll()           |
| --------------------------- | -------------------- |
| Une ligne                   | Toutes les lignes    |
| Utile pour un seul résultat | Utile pour une liste |

## 13.4 Afficher avec foreach

```php
foreach ($cours as $formation) {

    echo $formation['titre'];

}
```

Pourquoi `$formation['titre']` ?

Parce que chaque élément de `$cours` est un tableau associatif représentant une ligne SQL.

---

# 14. 🔎 GET et filtrage des formations

## 14.1 Comprendre GET

GET permet de transmettre des informations dans l'URL.

Exemple :

`index.php?category_id=2`

## 14.2 Formulaire HTML

```html
<form method="GET" action="index.php">

    <select name="category_id">

        <option value="">Toutes les catégories</option>

        <option value="1">Programmation</option>

    </select>

    <button type="submit">Filtrer</button>

</form>
```

Important : l'attribut `name` détermine la clé utilisée pour récupérer la valeur en PHP.

## 14.3 Récupérer la valeur

```php
$categoryId = $_GET['category_id'] ?? '';
```

## 14.4 Requête préparée

```php
$requete = $pdo->prepare("
    SELECT *
    FROM courses
    WHERE categories_id = :id
");

$requete->execute([
    'id' => $categoryId
]);

$cours = $requete->fetchAll(PDO::FETCH_ASSOC);
```

### Pourquoi prepare() ?

Pour séparer la structure SQL des valeurs envoyées par l'utilisateur et limiter les risques d'injection SQL.

---

# 15. 📝 POST et création d'un compte

C'est la fonctionnalité d'inscription de SkillNest.

## 15.1 Différence entre GET et POST

| GET                   | POST                                |
| --------------------- | ----------------------------------- |
| Données dans l'URL    | Données dans le corps de la requête |
| Recherche et filtrage | Formulaires d'envoi                 |
| `$_GET`               | `$_POST`                            |

## 15.2 Formulaire HTML

```html
<form method="POST" action="register.php">

    <input type="text" name="nom">

    <input type="email" name="email">

    <input type="password" name="mdp">

    <button type="submit">
        Créer mon compte
    </button>

</form>
```

## 15.3 Vérifier la méthode HTTP

```php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Traiter les informations

}
```

Pourquoi ?

La page peut être ouverte directement en GET. On ne doit traiter le formulaire que lorsqu'il est envoyé en POST.

## 15.4 Récupérer les informations

```php
$nom = trim($_POST['nom'] ?? '');
$email = trim($_POST['email'] ?? '');
$mdp = $_POST['mdp'] ?? '';
```

### $\_POST

Contient les données envoyées par un formulaire POST.

### trim()

Supprime les espaces au début et à la fin.

```php
trim("   Sara   ");
```

Résultat : `Sara`.

### ?? ''

Si la valeur n'existe pas ou vaut NULL, on utilise une chaîne vide.

Cela évite notamment l'erreur Undefined array key.

## 15.5 Validation du nom

```php
if ($nom === '') {

    $erreurs[] = "Le nom est obligatoire";

}
```

`===` effectue une comparaison stricte.

## 15.6 Validation de l'email

```php
if ($email === '') {

    $erreurs[] = "L'email est obligatoire";

} elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

    $erreurs[] = "L'email n'est pas valide";

}
```

`filter_var()` avec `FILTER_VALIDATE_EMAIL` vérifie le format de l'adresse.

## 15.7 Validation du mot de passe

```php
if (strlen($mdp) < 8) {

    $erreurs[] = "Minimum 8 caractères";

}
```

`strlen()` mesure la longueur en octets.

## 15.8 password_hash()

Ne jamais enregistrer directement un mot de passe en clair.

```php
$motDePasseHash = password_hash(
    $mdp,
    PASSWORD_DEFAULT
);
```

Cette fonction génère un hash sécurisé.

Pour vérifier le mot de passe lors de la connexion :

```php
password_verify($mdp, $motDePasseHash);
```

## 15.9 INSERT avec PDO

```php
$requete = $pdo->prepare("
    INSERT INTO users (nom, email, mot_de_passe)
    VALUES (:nom, :email, :mdp)
");

$requete->execute([
    'nom' => $nom,
    'email' => $email,
    'mdp' => $motDePasseHash
]);
```

### Comprendre les paramètres

- `:nom` : paramètre nommé.
- `:email` : paramètre nommé.
- `:mdp` : paramètre nommé.
- `execute()` : transmet les valeurs à la requête.

## 15.10 Gestion des erreurs SQL

```php
try {

    // INSERT dans la base

} catch (PDOException $e) {

    if ($e->errorInfo[1] == 1062) {

        $erreurs[] = "Cet email est déjà utilisé";

    } else {

        throw $e;

    }

}
```

Erreur MySQL 1062 : violation d'une contrainte UNIQUE.

Exemple : l'adresse email existe déjà.

## 15.11 Redirection

```php
header('Location: login.php?inscription=success');
exit;
```

- `header()` envoie un en-tête HTTP de redirection.
- `exit` arrête le script.

Il faut envoyer cette redirection avant toute sortie HTML.

---

# 16. 🔒 Sécurité en PHP

Quelques règles importantes :

| Fonction / méthode   | Utilité                             |
| -------------------- | ----------------------------------- |
| `htmlspecialchars()` | Sécuriser l'affichage HTML          |
| `password_hash()`    | Hacher un mot de passe              |
| `password_verify()`  | Vérifier un mot de passe            |
| `prepare()`          | Utiliser des paramètres SQL         |
| `filter_var()`       | Valider certaines données           |
| `trim()`             | Nettoyer les espaces aux extrémités |

## 16.1 htmlspecialchars()

```php
<?= htmlspecialchars(
    $nom,
    ENT_QUOTES,
    'UTF-8'
) ?>
```

Cette fonction transforme les caractères spéciaux en entités HTML afin d'éviter notamment l'exécution de code injecté dans la page.

## 16.2 Pourquoi ne pas confondre validation et sécurité ?

- `required` dans HTML améliore l'expérience utilisateur.
- Les vérifications PHP sont indispensables côté serveur.
- `prepare()` protège les requêtes SQL paramétrées.
- `htmlspecialchars()` protège l'affichage HTML.
- `password_hash()` protège les mots de passe stockés.

---

# 17. ⚠️ Gestion des erreurs

Voici quelques erreurs rencontrées pendant le développement.

| Erreur                       | Signification         | Solution                      |
| ---------------------------- | --------------------- | ----------------------------- |
| Undefined array key          | Clé absente           | Utiliser `??`                 |
| Undefined variable           | Variable non définie  | Vérifier son initialisation   |
| Duplicate entry              | Doublon UNIQUE        | Vérifier les valeurs          |
| Foreign key constraint fails | Violation FK          | Vérifier les relations        |
| Table doesn't exist          | Table absente         | Vérifier la base et le schéma |
| Access denied                | Problème d'accès      | Vérifier les identifiants     |
| Failed to open stream        | Chemin incorrect      | Vérifier `__DIR__`            |
| SQLSTATE                     | Erreur liée à PDO/SQL | Lire le message et le code    |

### Exemple 1 : Undefined array key

Incorrect :

```php
$email = $_POST['email'];
```

Correct :

```php
$email = $_POST['email'] ?? '';
```

### Exemple 2 : Mauvaise constante

Incorrect :

```php
ENT8QUOTES
```

Correct :

```php
ENT_QUOTES
```

### Exemple 3 : Mauvaise balise PHP

Incorrect :

```php
<? php
```

Correct :

```php
<?php
```

### Exemple 4 : Mauvaise syntaxe HTML

Incorrect :

```html
<form class=flex justify-center>
```

Correct :

```html
<form class="flex justify-center">
```

---

# 18. 🌿 Git et GitHub

Git permet de suivre les modifications du code.

GitHub permet d'héberger le dépôt et de collaborer.

## Les commandes essentielles

```bash
# Vérifier l'état
git status

# Ajouter les fichiers
git add .

# Créer un commit
git commit -m "feat: add registration form"

# Envoyer les modifications
git push origin main

# Récupérer les modifications
git pull origin main

# Consulter les commits
git log --oneline

# Voir les branches
git branch
```

### Les notions

- Repository : dépôt du projet.
- Commit : sauvegarde d'un ensemble de modifications.
- Branch : branche de développement.
- Push : envoyer les commits vers le dépôt distant.
- Pull : récupérer les modifications et les intégrer.
- Clone : copier un dépôt distant en local.
- Merge : fusionner des branches.

---

# 19. ⌨️ Commandes à mémoriser

## Docker

```bash
docker compose up -d
docker compose ps
docker compose logs
docker compose down
docker compose down -v
```

Attention : `down -v` supprime les volumes associés et peut donc supprimer les données persistées.

## MySQL

```sql
SHOW DATABASES;
USE skillnest;
SHOW TABLES;
DESCRIBE users;
SELECT * FROM users;
```

## PHP

```php
echo "Bonjour";

var_dump($variable);

print_r($tableau);

isset($variable);

empty($variable);
```

---

# 20. 🧠 Quiz et auto-évaluation

L'objectif est de vérifier que je comprends le code et pas seulement de le recopier.

## Niveau 1 — Compréhension

- Quelle est la différence entre UML et ERD ?
- Quelle est la différence entre PK et FK ?
- Pourquoi créer une table enrollments ?
- Quelle est la différence entre CASCADE et RESTRICT ?
- Quelle est la différence entre Dockerfile et docker-compose.yml ?

## Niveau 2 — SQL

- Quelle est la différence entre INNER JOIN et LEFT JOIN ?
- Pourquoi utiliser GROUP BY ?
- Quelle est la différence entre WHERE et HAVING ?
- Pourquoi utiliser COUNT(enrollments.id) avec LEFT JOIN ?
- Pourquoi utiliser UNIQUE(user_id, course_id) ?

## Niveau 3 — PHP

- Quelle est la différence entre `fetch()` et `fetchAll()` ?
- Quelle est la différence entre `query()` et `prepare()` ?
- À quoi sert `require_once` ?
- Pourquoi utiliser `$_SERVER['REQUEST_METHOD']` ?
- À quoi servent `trim()` et `filter_var()` ?

## Niveau 4 — Sécurité et raisonnement

- Pourquoi utiliser `password_hash()` ?
- Pourquoi utiliser `htmlspecialchars()` ?
- Pourquoi ne pas faire confiance uniquement à `required` ?
- Pourquoi une erreur 1062 apparaît-elle ?
- Explique tout le fonctionnement de register.php.

---

# 21. 🎓 Objectif final : maîtriser SkillNest

Je considère que je maîtrise une notion lorsque je suis capable de :

- [ ] Expliquer la notion avec mes propres mots.
- [ ] Expliquer chaque ligne de syntaxe.
- [ ] Écrire un exemple sans copier.
- [ ] Reconnaître les erreurs.
- [ ] Corriger le code.
- [ ] Appliquer la notion dans une autre situation.
- [ ] Expliquer mon choix à l'oral.

## Mon engagement d'apprentissage

> Je ne veux pas seulement terminer SkillNest V2. Je veux comprendre chaque étape, savoir pourquoi j'utilise chaque instruction et être capable de reconstruire les fonctionnalités sans suivre un tutoriel.

**Du terminal au navigateur : comprendre avant de copier, pratiquer avant de mémoriser, maîtriser avant de passer à la suite.**

---

*Documentation personnelle de révision — SkillNest V2.*
# 🎓 21. Questions et réponses — Révision complète SkillNest V2

Cette partie permet de vérifier ma compréhension des notions étudiées. Chaque question est accompagnée d'une réponse et d'une explication pour comprendre le raisonnement.

---

# 📐 A. UML, ERD et conception

### 1. Quelle est la différence entre UML et ERD ?

**Réponse :**

- UML (cas d'utilisation) représente les fonctionnalités de l'application et les interactions entre les acteurs et le système.
- ERD représente la structure de la base de données : tables, colonnes, clés et relations.

**Exemple SkillNest :**

- UML : un visiteur peut créer un compte.
- ERD : la table `users` contient les informations du visiteur devenu apprenant.

### 2. Qu'est-ce qu'un acteur ?

**Réponse :**

Un acteur est une personne ou un système externe qui interagit avec notre application.

Dans SkillNest, les acteurs sont :
- Visiteur.
- Apprenant.
- Administrateur.

### 3. Quelle est la différence entre `include` et `extend` ?

**Réponse :**

- `include` représente un comportement obligatoirement intégré à un autre cas d'utilisation.
- `extend` représente un comportement supplémentaire qui intervient sous certaines conditions.

### 4. Qu'est-ce qu'une clé primaire (PK) ?

**Réponse :**

Une clé primaire identifie chaque ligne d'une table de manière unique.

Exemple :

```sql
id INT PRIMARY KEY AUTO_INCREMENT
```

### 5. Qu'est-ce qu'une clé étrangère (FK) ?

**Réponse :**

Une clé étrangère permet de créer une relation entre deux tables.

Exemple :

```sql
course_id INT,
FOREIGN KEY (course_id) REFERENCES courses(id)
```

### 6. Quelle est la différence entre 1:N et N:N ?

**Réponse :**

- 1:N : un élément peut être lié à plusieurs éléments d'une autre table.
- N:N : plusieurs éléments d'une table peuvent être liés à plusieurs éléments d'une autre table.

Exemple :
- Une formation possède plusieurs leçons : 1:N.
- Un apprenant peut suivre plusieurs formations : N:N.

La relation N:N est représentée par `enrollments`.

---

# 🐳 B. Docker et Docker Compose

### 7. Qu'est-ce que Docker ?

**Réponse :**

Docker permet d'exécuter des applications dans des environnements isolés appelés conteneurs.

### 8. Quelle est la différence entre une image et un conteneur ?

**Réponse :**

- Image : modèle utilisé pour créer un conteneur.
- Conteneur : instance créée à partir d'une image.

### 9. Quelle est la différence entre Dockerfile et docker-compose.yml ?

**Réponse :**

- Dockerfile décrit comment construire une image.
- docker-compose.yml décrit comment lancer et configurer plusieurs services.

Dans SkillNest, Docker Compose gère PHP-Apache et MySQL.

### 10. Pourquoi utiliser Docker Compose ?

**Réponse :**

Pour gérer plusieurs services avec un seul fichier de configuration et lancer l'environnement avec une seule commande.

### 11. À quoi sert un volume Docker ?

**Réponse :**

Un volume permet de conserver les données même si le conteneur est supprimé.

Exemple : le volume `skillnest_v2_data` conserve les données MySQL.

### 12. Pourquoi MySQL utilise le port 3307 dans SkillNest ?

**Réponse :**

Parce que le port local 3307 est associé au port 3306 du conteneur MySQL.

Cela permet d'accéder à MySQL depuis l'ordinateur sans devoir utiliser le même port local.

### 13. Pourquoi les scripts SQL ne se réexécutent-ils pas à chaque démarrage ?

**Réponse :**

Les scripts placés dans `/docker-entrypoint-initdb.d/` sont exécutés lors de l'initialisation de la base, généralement lorsque le répertoire de données MySQL est vide.

---

# 🗄️ C. SQL et MySQL

### 14. Quelle est la différence entre SQL et MySQL ?

**Réponse :**

- SQL est un langage permettant de communiquer avec une base relationnelle.
- MySQL est un système de gestion de base de données qui utilise SQL.

### 15. Quelle est la différence entre DELETE, DROP et TRUNCATE ?

**Réponse :**

- DELETE : supprime des lignes.
- DROP : supprime une table ou une base.
- TRUNCATE : vide une table en supprimant toutes ses lignes.

### 16. À quoi sert AUTO_INCREMENT ?

**Réponse :**

À générer automatiquement un identifiant numérique pour chaque nouvelle ligne.

### 17. Pourquoi utiliser NOT NULL ?

**Réponse :**

Pour obliger l'utilisateur à fournir une valeur dans une colonne.

### 18. Quelle est la différence entre UNIQUE et PRIMARY KEY ?

**Réponse :**

- PRIMARY KEY identifie chaque ligne et ne peut pas être NULL.
- UNIQUE empêche les valeurs dupliquées, mais une colonne UNIQUE peut généralement accepter NULL selon les règles MySQL.

### 19. Pourquoi utiliser DEFAULT ?

**Réponse :**

Pour attribuer une valeur automatiquement lorsqu'aucune valeur n'est fournie.

Exemple :

```sql
role ENUM('apprenant', 'admin')
DEFAULT 'apprenant'
```

### 20. À quoi sert CHECK ?

**Réponse :**

À imposer une condition aux valeurs enregistrées.

Exemple :

```sql
CHECK (progress BETWEEN 0 AND 100)
```

### 21. Pourquoi utiliser UNIQUE(course_id, position) ?

**Réponse :**

Pour empêcher deux leçons d'avoir la même position dans une même formation.

La position peut cependant être réutilisée dans un autre cours.

### 22. Pourquoi utiliser UNIQUE(user_id, course_id) ?

**Réponse :**

Pour empêcher un même utilisateur de s'inscrire plusieurs fois à la même formation.

### 23. Quelle est la différence entre CASCADE et RESTRICT ?

**Réponse :**

- CASCADE : supprime automatiquement les lignes liées.
- RESTRICT : empêche la suppression du parent lorsqu'il existe des lignes liées.

Dans SkillNest :
- Supprimer un cours supprime ses leçons.
- Supprimer un cours avec des inscriptions est refusé.

### 24. Qu'est-ce qu'une relation N:N ?

**Réponse :**

C'est une relation où plusieurs lignes d'une table peuvent être associées à plusieurs lignes d'une autre table.

On utilise une table intermédiaire appelée table d'association.

Dans SkillNest, cette table est `enrollments`.

---

# 🔗 D. Requêtes SQL multi-tables

### 25. À quoi sert JOIN ?

**Réponse :**

JOIN permet de récupérer des informations provenant de plusieurs tables liées.

### 26. Quelle est la différence entre INNER JOIN et LEFT JOIN ?

**Réponse :**

- INNER JOIN retourne uniquement les lignes qui possèdent une correspondance dans les deux tables.
- LEFT JOIN retourne toutes les lignes de la table gauche, même sans correspondance dans la table droite.

### 27. À quoi sert ON ?

**Réponse :**

ON définit la condition de liaison entre deux tables.

Exemple :

```sql
ON courses.id = lessons.course_id
```

### 28. Quelle est la différence entre WHERE et HAVING ?

**Réponse :**

- WHERE filtre les lignes avant le regroupement.
- HAVING filtre les groupes après GROUP BY.

### 29. À quoi sert GROUP BY ?

**Réponse :**

À regrouper les lignes qui possèdent une même valeur dans une ou plusieurs colonnes.

Exemple :

```sql
SELECT course_id, COUNT(*)
FROM enrollments
GROUP BY course_id;
```

Cette requête compte les inscriptions de chaque cours.

### 30. À quoi sert COUNT() ?

**Réponse :**

À compter les lignes ou les valeurs non NULL d'une colonne.

```sql
SELECT COUNT(*)
FROM users;
```

### 31. Quelle est la différence entre COUNT(*) et COUNT(id) ?

**Réponse :**

- COUNT(*) compte les lignes.
- COUNT(id) compte les valeurs non NULL de la colonne `id`.

### 32. Pourquoi utiliser COUNT(enrollments.id) avec LEFT JOIN ?

**Réponse :**

Pour compter les inscriptions réelles et afficher zéro pour les cours sans inscription.

Avec COUNT(*), la ligne conservée par LEFT JOIN serait comptée même si aucune inscription n'existe.

### 33. À quoi sert SUM() ?

**Réponse :**

À calculer la somme des valeurs d'une colonne.

Exemple :

```sql
SELECT SUM(duration_minutes)
FROM lessons;
```

### 34. À quoi sert HAVING COUNT(*) >= 2 ?

**Réponse :**

À conserver uniquement les groupes contenant au moins deux lignes.

Dans SkillNest, cela permet de trouver les apprenants inscrits à au moins deux cours.

### 35. Pourquoi utiliser ORDER BY ?

**Réponse :**

Pour trier les résultats.

- ASC : ordre croissant.
- DESC : ordre décroissant.

### 36. Qu'est-ce qu'un alias SQL ?

**Réponse :**

Un alias est un nom temporaire donné à une table ou une colonne.

Exemple :

```sql
SELECT courses.titre AS formation
FROM courses;
```

---

# 🧠 E. Normalisation

### 37. Qu'est-ce que la normalisation ?

**Réponse :**

C'est une méthode d'organisation des données qui permet de réduire les répétitions et les incohérences.

### 38. Pourquoi éviter de stocker le nombre d'inscrits dans deux endroits ?

**Réponse :**

Parce que les informations peuvent devenir différentes.

Dans SkillNest, le nombre réel d'inscriptions peut être calculé à partir de la table `enrollments`.

```sql
SELECT COUNT(*)
FROM enrollments
WHERE course_id = 1;
```

---

# 🐘 F. PHP

### 39. Qu'est-ce que PHP ?

**Réponse :**

PHP est un langage de programmation exécuté côté serveur. Il permet de traiter les formulaires, communiquer avec une base de données et générer du HTML.

### 40. Quelle est la différence entre echo et print_r() ?

**Réponse :**

- echo affiche une ou plusieurs chaînes.
- print_r() permet d'afficher le contenu d'un tableau ou d'une variable de manière lisible.

### 41. Comment déclarer une variable en PHP ?

**Réponse :**

Une variable commence par le symbole `$`.

```php
$nom = "Sara";
```

### 42. Quelle est la différence entre == et === ?

**Réponse :**

- `==` compare les valeurs après conversion éventuelle des types.
- `===` compare les valeurs et leurs types sans conversion.

### 43. À quoi sert foreach ?

**Réponse :**

À parcourir les éléments d'un tableau.

```php
foreach ($cours as $formation) {
    echo $formation['titre'];
}
```

### 44. Quelle est la différence entre fetch() et fetchAll() ?

**Réponse :**

- fetch() récupère une ligne.
- fetchAll() récupère toutes les lignes restantes du résultat.

### 45. À quoi sert require_once ?

**Réponse :**

À inclure un fichier PHP une seule fois.

Exemple :

```php
require_once __DIR__ . '/config/database.php';
```

Cela permet de réutiliser la connexion PDO sans recopier le code.

### 46. À quoi sert __DIR__ ?

**Réponse :**

Cette constante magique retourne le chemin absolu du dossier dans lequel se trouve le fichier PHP actuel.

Elle permet de construire des chemins fiables.

### 47. Quelle est la différence entre isset() et empty() ?

**Réponse :**

- isset() vérifie qu'une variable existe et n'est pas NULL.
- empty() vérifie si une valeur est considérée comme vide.

Attention : empty() considère notamment `0`, `"0"`, `false`, `NULL` et `""` comme vides.

---

# 🔌 G. PHP et PDO

### 48. Qu'est-ce que PDO ?

**Réponse :**

PDO est une interface PHP qui permet de communiquer avec plusieurs systèmes de bases de données.

### 49. Pourquoi utiliser PDO dans SkillNest ?

**Réponse :**

Pour connecter PHP à MySQL, exécuter des requêtes SQL, récupérer des résultats et gérer les erreurs.

### 50. Quelle est la différence entre query() et prepare() ?

**Réponse :**

- query() exécute directement une requête SQL.
- prepare() prépare une requête avec des paramètres qui seront transmis séparément.

On utilise prepare() lorsqu'une requête dépend de données fournies par l'utilisateur.

### 51. À quoi sert execute() ?

**Réponse :**

À exécuter une requête préparée en lui transmettant les valeurs des paramètres.

### 52. Pourquoi utiliser try et catch ?

**Réponse :**

Pour surveiller les opérations susceptibles de provoquer une exception et gérer les erreurs sans arrêter brutalement l'application.

### 53. À quoi sert PDO::ATTR_ERRMODE ?

**Réponse :**

À définir la manière dont PDO gère les erreurs.

Avec :

```php
$pdo->setAttribute(
    PDO::ATTR_ERRMODE,
    PDO::ERRMODE_EXCEPTION
);
```

PDO déclenche une exception lorsqu'une erreur survient.

---

# 📝 H. GET, POST et formulaires

### 54. Quelle est la différence entre GET et POST ?

**Réponse :**

GET transmet généralement les données dans l'URL. POST transmet les données dans le corps de la requête HTTP.

Dans SkillNest :
- GET : filtrer les formations.
- POST : créer un compte.

### 55. À quoi sert $_GET ?

**Réponse :**

À récupérer les données envoyées avec la méthode GET.

```php
$categoryId = $_GET['category_id'] ?? '';
```

### 56. À quoi sert $_POST ?

**Réponse :**

À récupérer les données envoyées avec un formulaire POST.

```php
$nom = $_POST['nom'] ?? '';
```

### 57. À quoi sert $_SERVER['REQUEST_METHOD'] ?

**Réponse :**

À connaître la méthode HTTP utilisée pour accéder à la page.

```php
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Traitement du formulaire
}
```

### 58. Pourquoi utiliser trim() ?

**Réponse :**

Pour supprimer les espaces au début et à la fin d'une chaîne.

Cela évite qu'un utilisateur saisisse uniquement des espaces dans le champ nom.

### 59. À quoi sert filter_var() ?

**Réponse :**

À filtrer ou valider une donnée.

Exemple :

```php
filter_var($email, FILTER_VALIDATE_EMAIL);
```

Cette instruction vérifie si l'adresse email possède un format valide.

### 60. Pourquoi utiliser strlen() ?

**Réponse :**

Pour mesurer la longueur d'une chaîne en octets.

Dans notre formulaire, elle permet de vérifier la longueur minimale du mot de passe.

---

# 🔐 I. Sécurité PHP

### 61. Pourquoi utiliser password_hash() ?

**Réponse :**

Pour transformer un mot de passe en hash avant de l'enregistrer dans la base de données.

On ne doit jamais stocker un mot de passe en clair.

### 62. Quelle est la différence entre password_hash() et password_verify() ?

**Réponse :**

- password_hash() crée le hash.
- password_verify() vérifie si un mot de passe correspond au hash enregistré.

### 63. Pourquoi utiliser htmlspecialchars() ?

**Réponse :**

Pour convertir les caractères spéciaux en entités HTML lors de l'affichage et limiter les risques de XSS.

Exemple :

```php
htmlspecialchars($nom, ENT_QUOTES, 'UTF-8');
```

### 64. Pourquoi utiliser des requêtes préparées ?

**Réponse :**

Pour séparer les données utilisateur de la structure SQL et réduire les risques d'injection SQL.

### 65. Pourquoi required ne suffit-il pas ?

**Réponse :**

Parce que required est une validation côté navigateur. Elle peut être contournée.

Il faut toujours vérifier les données côté serveur avec PHP.

### 66. Pourquoi utiliser UNIQUE pour l'email ?

**Réponse :**

Pour empêcher deux comptes de posséder la même adresse email.

La vérification côté PHP améliore le message affiché, tandis que la contrainte UNIQUE dans MySQL garantit l'intégrité des données.

### 67. Que signifie l'erreur MySQL 1062 ?

**Réponse :**

Elle indique une violation de contrainte UNIQUE : une valeur déjà existante a été insérée.

Dans SkillNest, elle peut apparaître lorsqu'un visiteur essaie de créer un compte avec un email déjà utilisé.

---

# 🔄 J. Comprendre le fonctionnement complet de register.php

### 68. Explique le fonctionnement de la page register.php.

**Réponse :**

Le traitement se déroule en plusieurs étapes :

1. `require_once` inclut la connexion PDO.
2. Un tableau `$erreurs` est initialisé.
3. PHP vérifie si le formulaire a été envoyé en POST.
4. `$_POST` récupère les informations.
5. `trim()` nettoie le nom et l'email.
6. PHP vérifie que les champs obligatoires sont remplis.
7. `filter_var()` vérifie le format de l'email.
8. `strlen()` vérifie la longueur minimale du mot de passe.
9. Si aucune erreur n'existe, `password_hash()` génère le hash.
10. `prepare()` prépare la requête INSERT.
11. `execute()` transmet les valeurs à MySQL.
12. Si l'email existe déjà, l'erreur 1062 est interceptée.
13. Si l'inscription réussit, `header()` redirige vers login.php.

### 69. Pourquoi initialiser $erreurs = [] ?

**Réponse :**

Parce que nous voulons stocker plusieurs erreurs dans un tableau et les afficher ensemble.

### 70. Pourquoi utiliser $erreurs[] ?

**Réponse :**

Pour ajouter une nouvelle erreur à la fin du tableau.

```php
$erreurs[] = "Email invalide";
```

### 71. Pourquoi utiliser empty($erreurs) ?

**Réponse :**

Pour vérifier si le tableau ne contient aucune erreur.

```php
if (empty($erreurs)) {
    // Continuer l'inscription
}
```

### 72. Pourquoi utiliser exit après header() ?

**Réponse :**

Pour arrêter immédiatement l'exécution du script après la redirection.

---

# ⭐ K. Questions pratiques : que se passe-t-il si... ?

| Situation | Résultat attendu |
|---|---|
| Nom vide | Message d'erreur |
| Email vide | Message d'erreur |
| Email mal formaté | Message d'erreur |
| Email déjà utilisé | Erreur MySQL 1062 interceptée |
| Mot de passe de moins de 8 caractères | Message d'erreur |
| Tous les champs sont valides | Création du compte |
| Mot de passe enregistré | Il est stocké sous forme de hash |
| Cours sans inscription | Affiché avec 0 inscription |
| Suppression d'un cours avec des leçons | Les leçons sont supprimées |
| Suppression d'un cours avec des inscriptions | Suppression refusée |
| Double inscription au même cours | Erreur UNIQUE |

---

# 🏆 L. Questions d'entretien technique

### 73. Présente SkillNest V2 en quelques phrases.

**Réponse proposée :**

SkillNest est une plateforme de formation en ligne développée avec PHP, MySQL et Docker. Le projet permet aux visiteurs de consulter les formations et de créer un compte. Les apprenants peuvent s'inscrire aux cours et suivre leurs leçons. L'administrateur est responsable de la gestion des formations. J'ai travaillé sur la conception UML et ERD, les relations SQL, les requêtes multi-tables et l'intégration de PHP avec PDO.

### 74. Quelle difficulté technique as-tu rencontrée ?

**Réponse proposée :**

J'ai rencontré des difficultés avec les chemins d'inclusion PHP et l'organisation des fichiers. J'ai appris à utiliser `__DIR__` avec `require_once` pour construire des chemins fiables. J'ai également appris à comprendre les erreurs SQL liées aux clés étrangères et aux contraintes UNIQUE.

### 75. Qu'as-tu appris grâce à ce projet ?

**Réponse proposée :**

J'ai appris à relier plusieurs technologies dans un même projet : Docker pour l'environnement, MySQL pour les données, SQL pour les manipulations et PHP avec PDO pour développer les fonctionnalités côté serveur. J'ai surtout appris à comprendre le fonctionnement complet d'une application, de la base de données jusqu'à l'affichage dans le navigateur.

---

# ✅ Mon objectif de maîtrise

Je dois être capable de répondre aux questions sans lire les réponses, puis de reproduire les exemples sans copier.

**Une notion est maîtrisée lorsque je sais l'expliquer, l'écrire, l'utiliser et corriger une erreur liée à cette notion.**
