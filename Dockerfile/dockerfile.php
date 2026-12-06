# Use an official PHP-FPM image (adjust version as needed)
FROM php:8.4-fpm

# Install PHP extensions
# xsl is required: the xml theme converts its document to html server side through
# XSLTProcessor, and without the extension the php-fpm container answers xml to a browser
RUN apt-get update && apt-get install -y \
	libfreetype-dev libjpeg62-turbo-dev libpng-dev \
	libcurl4-openssl-dev libxml2-dev libxslt1-dev \
	&& docker-php-ext-configure gd --with-freetype --with-jpeg \
	&& docker-php-ext-install -j$(nproc) gd mysqli xsl \
	&& rm -rf /var/lib/apt/lists/*

# Copy the custom configuration file
COPY ./leafok_bbs/Dockerfile/php.ini /usr/local/etc/php/php.ini

# Set ownership to www-data user and group
RUN mkdir -p /var/lib/php/sessions \
	&& chown -R www-data:www-data /var/lib/php/sessions

# Install the solr extension via PECL
RUN pecl install solr-2.9.3 \
	&& docker-php-ext-enable solr

COPY ./script/export_xml_to_solr.sh /usr/local/bin/export_xml_to_solr.sh
RUN chmod +x /usr/local/bin/export_xml_to_solr.sh
