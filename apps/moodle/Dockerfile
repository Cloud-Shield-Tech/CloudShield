FROM php:8.3-apache
RUN apt-get update && apt-get install -y --no-install-recommends \
    git libicu-dev libzip-dev libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    libxml2-dev libonig-dev libcurl4-openssl-dev libwebp-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg --with-webp \
    && docker-php-ext-install -j2 mysqli pdo_mysql intl zip gd soap mbstring opcache exif curl \
    && rm -rf /var/lib/apt/lists/*
RUN git clone --depth 1 --branch MOODLE_405_STABLE https://github.com/moodle/moodle.git /tmp/moodle \
    && rm -rf /tmp/moodle/.git && cp -a /tmp/moodle/. /var/www/html/ \
    && rm -rf /tmp/moodle && mkdir -p /var/moodledata \
    && chown -R www-data:www-data /var/www/html /var/moodledata \
    && if [ -d /var/www/html/public ]; then \
         sed -i 's|/var/www/html|/var/www/html/public|g' /etc/apache2/sites-available/000-default.conf /etc/apache2/apache2.conf; \
       fi
RUN echo 'max_input_vars=5000' > /usr/local/etc/php/conf.d/moodle.ini
