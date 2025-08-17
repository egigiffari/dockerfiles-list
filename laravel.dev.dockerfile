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

# Set working directory untuk Laravel
WORKDIR /var/www/html

# Menambahkan user dan group dengan UID dan GID yang sesuai
RUN groupadd -g 1000 dockeruser && useradd -m -u 1000 -g dockeruser dockeruser

# Menggunakan user tersebut saat menjalankan aplikasi
USER dockeruser

EXPOSE 9000

CMD ["php-fpm"]