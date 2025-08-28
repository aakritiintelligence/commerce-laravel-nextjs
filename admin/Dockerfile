# # Use official PHP image with necessary extensions
# FROM php:8.2-fpm
FROM aakritiintell/ecommerce-admin:beta

# Set working directory
WORKDIR /var/www

# Copy Composer from official image
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Copy Laravel project files
 COPY . /var/www

 # Set permissions
RUN chown -R www-data:www-data /var/www \
    && chmod -R 755 /var/www/storage

# Install PHP dependencies
RUN composer install --no-dev --optimize-autoloader

# Set permissions
RUN chown -R www-data:www-data /var/www \
    && chmod -R 755 storage \
    && chmod -R 755 bootstrap/cache

# Install L5 Swagger package
RUN composer require "darkaonline/l5-swagger"

# Create .env if it doesn't exist
RUN cp .env.example .env || true

# Generate application key
RUN php artisan key:generate

# Clear caches
RUN php artisan config:clear && php artisan cache:clear && php artisan route:clear



# Expose port
EXPOSE 9000

# Run Laravel using built-in PHP server (optional alternative to php-fpm)
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=9000"]


# # Use official PHP image with necessary extensions
# FROM php:8.2-fpm

# # Set working directory
# WORKDIR /var/www

# # Install system dependencies
# RUN apt-get update && apt-get install -y \
#     git \
#     curl \
#     libpng-dev \
#     libonig-dev \
#     libxml2-dev \
#     zip \
#     unzip \
#     libzip-dev \
#     && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd zip

# # Install Composer
# COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# # Copy existing application
# COPY . /var/www
# Install L5 Swagger package
# RUN composer require "darkaonline/l5-swagger"
# 
# # Set permissions
# RUN chown -R www-data:www-data /var/www \
#     && chmod -R 755 /var/www/storage

# # Expose port
# EXPOSE 9000

# CMD ["php-fpm"]
