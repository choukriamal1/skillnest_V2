FROM php:8.3-apache
# L'image officielle n'a pas le pilote MySQL de PDO : on l'ajoute.
RUN docker-php-ext-install pdo_mysql