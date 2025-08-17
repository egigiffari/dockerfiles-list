FROM php:8.2-fpm-alpine
    

RUN apk add --no-cache \
    freetype-dev \
    libjpeg-turbo-dev \
    libpng-dev \
    zip \
    git \
    bash \
    curl \
    libzip-dev \
    postgresql-dev \
    postgresql-client \
    && docker-php-ext-configure zip \
    && docker-php-ext-install gd zip pdo pdo_mysql pdo_pgsql


# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Install NVM (Node Version Manager)
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.3/install.sh | bash

# Set working directory untuk Laravel
WORKDIR /var/www/html

EXPOSE 9000

CMD ["php-fpm"]