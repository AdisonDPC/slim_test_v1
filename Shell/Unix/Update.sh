#!/bin/bash

READLINK=$(readlink -f ${0});
ROOT_PATH=$(dirname $(dirname $(dirname ${READLINK})));

echo 'ROOT_PATH = '${ROOT_PATH};

cd ${ROOT_PATH};

# Backup with timestamp before any changes.
TIMESTAMP=$(date +%Y%m%d_%H%M%S);

echo "Creating backups with timestamp: ${TIMESTAMP}";

[ -f composer.json ] && cp composer.json composer.json.backup_${TIMESTAMP};
[ -f composer.lock ] && cp composer.lock composer.lock.backup_${TIMESTAMP};

echo 'Backups created:';

[ -f composer.json.backup_${TIMESTAMP} ] && echo "  -  composer.json.backup_${TIMESTAMP}";
[ -f composer.lock.backup_${TIMESTAMP} ] && echo "  -  composer.lock.backup_${TIMESTAMP}";

# Clean previous installation to avoid conflicts.
rm -rf vendor composer.lock;

# Composer versions are limited to the current major (^N) to avoid breaking changes.
composer require -W \
    slim/slim:^4 \
    slim/psr7:^1 \
    nyholm/psr7:^1 \
    nyholm/psr7-server:^1 \
    guzzlehttp/psr7:^3 \
    slim/twig-view:^3 \
    kint-php/kint:^6 \
    php-di/slim-bridge:^3 \
    illuminate/database:^13 \
    vlucas/phpdotenv:^5 \
    slim/php-view:^3 \
    zeuxisoo/slim-whoops:^0.7;

echo 'composer: Installation completed. Checking vulnerabilities...';

composer audit;
