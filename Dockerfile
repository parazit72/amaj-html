FROM php:8.2-apache

# Enable mod_rewrite for Apache
RUN a2enmod rewrite

# Install any necessary extensions (e.g., gd for captcha)
RUN apt-get update && apt-get install -y \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

# Copy the application source code to the container
COPY ./HTML /var/www/html/

# Set correct permissions
RUN chown -R www-data:www-data /var/www/html
