FROM php:8.2-apache

RUN apt-get update && apt-get install -y libpq-dev \
    && docker-php-ext-install pdo pdo_pgsql pgsql

RUN echo "display_errors=Off" > /usr/local/etc/php/conf.d/prod.ini

COPY projeto/ /var/www/html/
EXPOSE 80