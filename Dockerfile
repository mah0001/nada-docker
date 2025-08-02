FROM php:8.4-apache
LABEL MAINTAINER Mehmood Asghar

# Copy configuration files
COPY php.ini /usr/local/etc/php/
COPY vhost.conf /etc/apache2/sites-available/000-default.conf

# Update package list
RUN apt-get update

# Install required system packages for PHP extensions
RUN apt-get install -y \
    libxslt-dev \
    libpng-dev \
    libzip-dev \
    zip \
    unzip

# Install PHP extensions
RUN docker-php-ext-install \
    mysqli \
    gd \
    xsl \
    zip

# Set up Apache and permissions
RUN chown -R www-data:www-data /var/www/html/ \
    && a2enmod rewrite

# Configure PEAR
RUN pear config-set php_ini /usr/local/etc/php/php.ini

EXPOSE 80 3306
