
USE skillnest;
SELECT * FROM categories;

--  titre, le formateur et le prix, 
SELECT titre, formateur, prix FROM courses;

--  les cours publiés, les cours gratuits et les cours débutant en français, 
SELECT etat,prix,niveau,language_cour FROM courses WHERE etat='publie'AND prix=0 AND niveau='debutant'AND language_cour='fr';

SELECT prix, titre, language_cour FROM courses 
WHERE prix BETWEEN 100 AND 300 
AND titre LIKE "%JavaScript%" 
AND language_cour IN ('fr', 'en');

-- les cours du plus récent au plus ancien et le Top 5 des mieux notés

SELECT * FROM courses ORDER BY date_pub DESC LIMIT 5;

SELECT DISTINCT formateur FROM courses WHERE note IS NULL ; 



-- les cours publiés avec le nom de leur catégorie
SELECT cour.titre, cour.etat, cate.nom AS namecat FROM courses cour
INNER JOIN categories cate ON cour.categories_id = cate.id
WHERE cour.etat='publie';

-- +---------------------------------+--------+---------------------------+
-- | titre                           | etat   | namecat                   |
-- +---------------------------------+--------+---------------------------+
-- | MySQL d�butant                  | publie | Base de donn�es           |
-- | SQL avanc�                      | publie | Base de donn�es           |
-- | Mod�lisation ERD                | publie | Base de donn�es           |
-- | Introduction � la cybers�curit� | publie | Cybers�curit�             |
-- | S�curit� des r�seaux            | publie | Cybers�curit�             |
-- | Protection des donn�es          | publie | Cybers�curit�             |
-- | Introduction � l IA             | publie | Intelligence artificielle |
-- | Machine Learning                | publie | Intelligence artificielle |
-- | Python pour IA                  | publie | Intelligence artificielle |
-- | Marketing digital d�butant      | publie | Marketing digital         |
-- | SEO et r�f�rencement            | publie | Marketing digital         |
-- | Social Media Marketing          | publie | Marketing digital         |
-- | Content Marketing               | publie | Marketing digital         |
-- | Introduction au C               | publie | Programmation             |
-- | Python d�butant                 | publie | Programmation             |
-- | JavaScript moderne              | publie | Programmation             |
-- | Python et les fichiers          | publie | Programmation             |
-- | HTML et CSS                     | publie | Web Design                |
-- | Figma d�butant                  | publie | Web Design                |
-- | Responsive Design               | publie | Web Design                |
-- +---------------------------------+--------+---------------------------+

--  les leçons d'un cours dans l'ordre 
SELECT cour.titre AS cours_nom, less.titre AS lessons_nom, less.position FROM courses cour
INNER JOIN lessons less ON cour.id = less.course_id
ORDER BY less.position ASC;

-- -- +----------------------------+-----------------------+----------+
-- | cours_nom                  | lessons_nom           | position |
-- +----------------------------+-----------------------+----------+
-- | Introduction au C          | Introduction          |        1 |
-- | Python d�butant            | Pr�sentation          |        1 |
-- | HTML et CSS                | Pr�sentation g�n�rale |        1 |
-- | JavaScript moderne         | D�couverte            |        1 |
-- | Python et les fichiers     | Premiers pas          |        1 |
-- | Programmation avanc�e en C | Introduction          |        1 |

-- | Introduction au C          | Les bases             |        2 |
-- | HTML et CSS                | Partie avanc�e        |        2 |
-- | Python et les fichiers     | Approfondissement     |        2 |
-- | Programmation avanc�e en C | Apprentissage         |        2 |
-- | JavaScript moderne         | Concepts principaux   |        2 |
-- | Python d�butant            | Les fondamentaux      |        2 |

-- | JavaScript moderne         | Projet pratique       |        3 |
-- | Programmation avanc�e en C | Mise en pratique      |        3 |
-- | Python d�butant            | Application pratique  |        3 |
-- | Python et les fichiers     | Exercices             |        3 |
-- | Introduction au C          | Exercices pratiques   |        3 |
-- | HTML et CSS                | Projet final          |        3 |
-- +----------------------------+-----------------------+----------+

--  la liste de mes cours avec ma progression
SELECT cour.titre, enrol.progression FROM courses cour 
INNER JOIN enrollments enrol ON cour.id = enrol.course_id
WHERE enrol.user_id = 2
ORDER BY enrol.progression DESC;

-- +--------------------+-------------+
-- | titre              | progression |
-- +--------------------+-------------+
-- | Python d�butant    |          50 |
-- | Introduction au C  |          20 |
-- | JavaScript moderne |           0 |
-- -- +--------------------+-------------+



-- Pourquoi utiliser LEFT JOIN ?
-- pour afficher tous les cours, même ceux qui n'ont aucun inscrit.

-- le nombre d'inscrits par cours (0 compris)

SELECT cour.titre, COUNT(enrol.user_id) AS nbr_inscrits 
FROM courses cour
LEFT JOIN enrollments enrol ON enrol.course_id = cour.id
GROUP BY cour.id, cour.titre;

-- +---------------------------------+--------------+
-- | titre                           | nbr_inscrits |
-- +---------------------------------+--------------+
-- | Content Marketing               |            0 |
-- | Deep Learning                   |            0 |
-- | Figma d�butant                  |            0 |
-- | HTML et CSS                     |            2 |
-- | Introduction � l IA             |            0 |
-- | Introduction � la cybers�curit� |            0 |
-- | Introduction au C               |            4 |
-- | JavaScript moderne              |            3 |
-- | Machine Learning                |            0 |
-- | Marketing digital d�butant      |            0 |
-- | Mod�lisation ERD                |            0 |
-- | MongoDB                         |            0 |
-- | MySQL d�butant                  |            0 |
-- | Programmation avanc�e en C      |            3 |
-- | Protection des donn�es          |            0 |
-- | Python d�butant                 |            4 |
-- | Python et les fichiers          |            3 |
-- | Python pour IA                  |            0 |
-- | Responsive Design               |            0 |
-- | S�curit� des r�seaux            |            0 |
-- | SEO et r�f�rencement            |            0 |
-- | Social Media Marketing          |            0 |
-- | SQL avanc�                      |            0 |
-- | UI Design avanc�                |            0 |
-- +---------------------------------+--------------+

--  la durée totale des leçons de chaque cours
SELECT cour.titre, SUM(lesson.duree_min) AS duree_total FROM courses cour
LEFT JOIN lessons lesson ON lesson.course_id = cour.id
GROUP BY cour.id, cour.titre;
 
-- +---------------------------------+-------------+
-- | titre                           | duree_total |
-- +---------------------------------+-------------+
-- | Content Marketing               |        NULL |
-- | Deep Learning                   |        NULL |
-- | Figma d�butant                  |        NULL |
-- | HTML et CSS                     |          85 |
-- | Introduction � l IA             |        NULL |
-- | Introduction � la cybers�curit� |        NULL |
-- | Introduction au C               |          70 |
-- | JavaScript moderne              |          85 |
-- | Machine Learning                |        NULL |
-- | Marketing digital d�butant      |        NULL |
-- | Mod�lisation ERD                |        NULL |
-- | MongoDB                         |        NULL |
-- | MySQL d�butant                  |        NULL |
-- | Programmation avanc�e en C      |          80 |
-- | Protection des donn�es          |        NULL |
-- | Python d�butant                 |          65 |
-- | Python et les fichiers          |          90 |
-- | Python pour IA                  |        NULL |
-- | Responsive Design               |        NULL |
-- | S�curit� des r�seaux            |        NULL |
-- | SEO et r�f�rencement            |        NULL |
-- | Social Media Marketing          |        NULL |
-- | SQL avanc�                      |        NULL |
-- | UI Design avanc�                |        NULL |
-- +---------------------------------+-------------+

--  les apprenants inscrits à au moins 2 cours
SELECT us.nom, COUNT(enrol.course_id) AS nbr_cours FROM users us
INNER JOIN enrollments enrol ON enrol.user_id = us.id
GROUP BY us.id, us.nom
HAVING nbr_cours >=2;

-- +---------+-----------+
-- | nom     | nbr_cours |
-- +---------+-----------+
-- | Amine   |         3 |
-- | Sara    |         2 |
-- | Youssef |         3 |
-- | Salma   |         2 |
-- | Omar    |         2 |
-- | Aya     |         2 |
-- | Mehdi   |         3 |
-- | Nour    |         2 |
-- +---------+-----------+

-- comparer la colonne students_count de la V1 au nombre réel d'inscriptions

SELECT cour.titre, COUNT(enrol.user_id) AS nbr_reel, cour.nbr_inscrit- COUNT(enrol.user_id) AS difference FROM courses cour
LEFT JOIN enrollments enrol ON enrol.course_id = cour.id
GROUP BY cour.id, cour.titre, cour.nbr_inscrit;

-- +---------------------------------+----------+------------+
-- | titre                           | nbr_reel | difference |
-- +---------------------------------+----------+------------+
-- | Introduction au C               |        4 |        116 |
-- | Python d�butant                 |        4 |        246 |
-- | JavaScript moderne              |        3 |        177 |
-- | Programmation avanc�e en C      |        3 |         -3 |
-- | Python et les fichiers          |        3 |         87 |
-- | HTML et CSS                     |        2 |        298 |
-- | Figma d�butant                  |        0 |        150 |
-- | Responsive Design               |        0 |        110 |
-- | UI Design avanc�                |        0 |          0 |
-- | MySQL d�butant                  |        0 |        210 |
-- | SQL avanc�                      |        0 |        130 |
-- | Mod�lisation ERD                |        0 |         85 |
-- | MongoDB                         |        0 |          0 |
-- | Introduction � la cybers�curit� |        0 |        140 |
-- | S�curit� des r�seaux            |        0 |        100 |
-- | Protection des donn�es          |        0 |          0 |
-- | Introduction � l IA             |        0 |        190 |
-- | Machine Learning                |        0 |        160 |
-- | Deep Learning                   |        0 |          0 |
-- | Python pour IA                  |        0 |         95 |
-- | Marketing digital d�butant      |        0 |        170 |
-- | SEO et r�f�rencement            |        0 |        125 |
-- | Social Media Marketing          |        0 |         80 |
-- | Content Marketing               |        0 |          0 |
-- +---------------------------------+----------+------------+