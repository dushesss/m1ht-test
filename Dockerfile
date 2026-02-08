FROM php:7.1-apache

# Репозитории Debian Buster → archive
RUN sed -i 's|deb.debian.org|archive.debian.org|g' /etc/apt/sources.list \
 && sed -i 's|security.debian.org|archive.debian.org|g' /etc/apt/sources.list \
 && sed -i '/buster-updates/d' /etc/apt/sources.list

RUN apt-get update -y --fix-missing \
 && apt-get install -y git zip unzip curl libpq-dev \
 && docker-php-ext-install pdo pdo_pgsql \
 && rm -rf /var/lib/apt/lists/*

# Composer 1
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');" \
 && php composer-setup.php --1 --install-dir=/usr/local/bin --filename=composer \
 && rm composer-setup.php

WORKDIR /var/www/html
