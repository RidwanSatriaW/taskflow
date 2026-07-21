FROM php:8.4-fpm

WORKDIR /var/www

RUN apt-get update && \
    apt-get install -y \
        git \
        curl \
        unzip \
        zip \
        libzip-dev \
        libicu-dev && \
    docker-php-ext-install \
        pdo_mysql \
        zip \
        intl

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

COPY docker/php/entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

CMD ["php-fpm"]