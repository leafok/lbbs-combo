FROM composer:2.11 AS composer_installer

# Set working directory
RUN mkdir -p /usr/local/composer

WORKDIR /usr/local/composer

COPY ./leafok_bbs/composer.json ./leafok_bbs/composer.lock ./
RUN /usr/bin/composer install --prefer-dist --no-scripts --no-progress

# Use the official Node image
FROM node:26-slim AS node_installer

# Set working directory
RUN mkdir -p /usr/local/node

WORKDIR /usr/local/node

COPY ./leafok_bbs/package*.json ./
RUN npm ci

# Use an official PHP-FPM image (adjust version as needed)
FROM php:8.4-fpm

# Install PHP extensions
RUN apt-get update && apt-get install -y \
	libfreetype-dev libjpeg62-turbo-dev libpng-dev \
	libcurl4-openssl-dev libxml2-dev libxslt1-dev \
	&& docker-php-ext-configure gd --with-freetype --with-jpeg \
	&& docker-php-ext-install -j$(nproc) gd mysqli xsl \
	&& rm -rf /var/lib/apt/lists/*

# Copy the custom configuration file
COPY ./leafok_bbs/Dockerfile/php.ini /usr/local/etc/php/php.ini
COPY ./leafok_bbs/Dockerfile/lbbs-entrypoint.sh /usr/local/bin/lbbs-entrypoint.sh
RUN chmod +x /usr/local/bin/lbbs-entrypoint.sh \
	&& mkdir -p /var/lib/php/sessions \
	&& chown -R www-data:www-data /var/lib/php/sessions

# Install the solr extension via PECL
RUN pecl install solr-2.10.1 \
	&& docker-php-ext-enable solr

# Copy dependency directories before application files so app edits do not
# invalidate the larger dependency layers.
COPY --from=composer_installer /usr/local/composer/vendor /var/www/html/vendor
COPY --from=node_installer /usr/local/node/node_modules /var/www/html/node_modules

# The upstream script resolves its root as the parent of its own directory, so it
# goes where the repository keeps it; taken from the submodule instead of a copy.
COPY ./leafok_bbs/scripts/export_xml_to_solr.sh /var/www/html/scripts/export_xml_to_solr.sh
RUN chmod +x /var/www/html/scripts/export_xml_to_solr.sh

WORKDIR /var/www/html

# Copy web application files used by php-fpm
COPY ./leafok_bbs/.htaccess /var/www/html/.htaccess
COPY ./leafok_bbs/bbs /var/www/html/bbs
COPY ./leafok_bbs/gen_ex /var/www/html/gen_ex
COPY ./leafok_bbs/lib /var/www/html/lib
COPY ./leafok_bbs/manage /var/www/html/manage
COPY ./leafok_bbs/term /var/www/html/term

RUN mkdir -p /var/www/html/bbs/cache \
	/var/www/html/bbs/upload \
	/var/www/html/bbs/images/face/upload_photo \
	/var/www/html/conf /var/www/html/stat \
	/var/www/html/export_xml \
	/var/www/html/gen_ex/attachment \
	/var/www/html/gen_ex/pack \
	/var/www/html/gen_ex/static

# Seed default configuration templates for a fresh conf volume.
COPY ./conf/db_conn.conf.php /var/www/html/conf/db_conn.conf.php
COPY ./conf/site.conf.php /var/www/html/conf/site.conf.php
COPY ./conf/smtp.conf.php /var/www/html/conf/smtp.conf.php
COPY ./leafok_bbs/TODO/conf/badwords.conf /var/www/html/conf/badwords.conf
COPY ./leafok_bbs/TODO/conf/deny_reg.conf /var/www/html/conf/deny_reg.conf
COPY ./conf/solr.conf.php /var/www/html/conf/solr.conf.php
COPY ./conf/solr.conf.sh /var/www/html/conf/solr.conf.sh

# Kept outside the web document root so an entrypoint can refresh runtime
# volumes that are mounted over /var/www/html/gen_ex without replacing it.
COPY --chown=www-data:www-data ./leafok_bbs/gen_ex /usr/share/lbbs/gen_ex

# Set ownership to www-data user and group
RUN chown -R www-data:www-data /var/www/html

ENTRYPOINT ["/usr/local/bin/lbbs-entrypoint.sh", "docker-php-entrypoint"]
CMD ["php-fpm"]
