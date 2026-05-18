FROM php:8.4-cli

# Install dependencies and PostgreSQL extensions
RUN apt-get update && apt-get install -y \
    libpq-dev \
    unzip \
    && docker-php-ext-install pdo pdo_pgsql \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /var/www

# Copy existing application directory contents
COPY . /var/www

# Install Composer globally inside the container
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Run the installation (This rebuilds the vendor folder in the cloud)
RUN composer install --no-interaction --prefer-dist --optimize-autoloader

# Expose port 8000 and start php-cli server
EXPOSE 8000
CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]