<?php

require_once __DIR__ . '/config/database.php';

$requete = $pdo->query("SELECT COUNT(*) FROM courses");
$resultat = $requete->fetchColumn();

// Récupérer les cours publiés

$requete = $pdo->query("SELECT cour.id, cour.titre, cour.etat, cour.description_cour, cour.prix, cour.niveau, cate.nom AS namecat FROM courses cour
INNER JOIN categories cate ON cour.categories_id = cate.id
WHERE cour.etat='publie'
");

$cours = $requete->fetchAll(PDO::FETCH_ASSOC);

// Récupérer toutes les catégories
$requete = $pdo->query("SELECT id, nom FROM categories");
$categories = $requete->fetchAll(PDO::FETCH_ASSOC);

?>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SkillNest | Apprendre autrement</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        body {
            background-color: #FCF7DF;
            color: #3E3630;
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <header class="flex justify-between items-center px-10 py-5">

        <h1 class="text-2xl font-bold">
            Skill<span class="text-[#A79A8A]">Nest.</span>
        </h1>

        <nav class="flex items-center gap-6">
            <a href="#" class="hover:text-[#A79A8A]">Accueil</a>
            <a href="#formations" class="hover:text-[#A79A8A]">Formations</a>

            <a href="pages/login.php"
               class="border border-[#3E3630] px-5 py-2 rounded-lg hover:bg-[#3E3630] hover:text-white">
                Connexion
            </a>

            <a href="pages/register.php"
               class="bg-[#3E3630] text-white px-5 py-2 rounded-lg hover:bg-[#A79A8A]">
                Inscription
            </a>
        </nav>

    </header>


    <!-- HERO SECTION -->
    <main class="px-10 py-24 text-center">

        <p class="text-[#A79A8A] font-semibold mb-4">
            BIENVENUE SUR SKILLNEST
        </p>

        <h2 class="text-5xl font-bold leading-tight mb-6">
            Développez vos compétences,
            <br>
            construisez votre avenir.
        </h2>

        <p class="text-lg text-gray-600 max-w-2xl mx-auto mb-8">
            Découvrez des formations adaptées à vos objectifs,
            apprenez à votre rythme et avancez vers votre réussite.
        </p>

        <div class="flex justify-center gap-4">

            <a href="#formations"
               class="bg-[#3E3630] text-white px-7 py-3 rounded-lg hover:bg-[#A79A8A]">
                Découvrir les formations
            </a>

            <a href="pages/register.php"
               class="border border-[#3E3630] px-7 py-3 rounded-lg hover:bg-[#A79A8A]">
                Commencer maintenant
            </a>

        </div>

    </main>


    <!-- FORMATIONS -->
    <section id="formations" class="px-10 py-16">

        <h2 class="text-3xl font-bold text-center mb-4">
            Explorez nos formations
        </h2>

        <p class="text-center text-gray-600 mb-12">
            Trouvez la formation qui correspond à vos ambitions.
        </p>

        <p class="text-center text-[#A79A8A] mb-8">
            <?= $resultat ?> formations disponibles
        </p>

        <form method="GET" action="index.php" class="flex justify-center gap-3 mb-10">
            <select name="category_id" class="border border-[#A79A8A] rounded-lg px-4 py-3">
                <option value="">Toutes les catégories</option>
                <?php foreach($categories as $categorie) { ?>
                    <option value="<?= (int) $categorie['id'] ?> ">
                        <?= htmlspecialchars($categorie['nom'], ENT_QUOTES, 'UTF-8') ?>
                    </option> 
                <?php } ?>
            </select>
            <button type="submit" class="bg-[#3E3630] text-white px-6 py-3 rounded-lg">Filter</button>
        </form>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">

        <?php foreach ($cours as $formation) { ?>

            <div class="bg-white p-6 rounded-xl shadow-sm">
                <p class="text-sm text-[#A79A8A] font-semibold mb-2"> 
                    <?= htmlspecialchars($formation['namecat'], ENT_QUOTES, 'UTF-8') ?>
                </p>   

                <h3 class="text-xl font-bold mb-3">
                    <?=htmlspecialchars($formation['titre'], ENT_QUOTES, 'UTF-8') ?>
                </h3>
                <p class="text-gray-600 mb-4">
                    <?=htmlspecialchars($formation['description_cour'], ENT_QUOTES, 'UTF-8') ?>
                </p>
                <p class="font-semibold mb-4">
                    Prix: <?=htmlspecialchars((string)$formation['prix'], ENT_QUOTES, 'UTF-8') ?>DH
                </p>

                <a href="course.php?id=<?= (int) $formation['id'] ?>" class="text-[#A79A8A] font-semibold">
                    Voir le cours →
                </a>
            </div>
        <?php } ?>
        <?php if(empty($cours)) { ?>
            <p class="col-span-3 text-center text-gray-600">
                Aucun cours disponible.
            </p>
        <?php } ?>
        </div>
    </section>


    <!-- FOOTER -->
    <footer class="bg-[#3E3630] text-white text-center py-6 mt-16">
        <p>© 2026 SkillNest. Tous droits réservés.</p>
    </footer>

</body>
</html>