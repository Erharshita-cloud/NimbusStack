#!/bin/bash
set -euxo pipefail

# Log User Data
exec > >(tee /var/log/user-data.log | logger -t user-data) 2>&1

echo "========== USER DATA STARTED =========="

# Update OS
dnf update -y

# Install Apache
dnf install -y httpd

# Install PHP and required extensions
dnf install -y \
php \
php-cli \
php-common \
php-mysqlnd \
php-json \
php-mbstring \
php-xml \
php-gd \
php-curl \
php-opcache

# Install Git
dnf install -y git

# Install unzip
dnf install -y unzip

# Install MariaDB Client
dnf install -y mariadb105

# Enable Apache
systemctl enable httpd
systemctl start httpd

# Clean existing files
rm -rf /var/www/html/*

# Clone application
git clone https://github.com/Erharshita-cloud/napoleon-bikes-platform.git /tmp/napoleon-bikes-platform

# Copy files
cp -a /tmp/napoleon-bikes-platform/. /var/www/html/

# Remove temporary files
rm -rf /tmp/napoleon-bikes-platform

# Create environment file
cat > /var/www/html/.env <<EOF
DB_HOST=systemthreetier-rds.chm8wsuk08mo.ap-south-1.rds.amazonaws.com
DB_PORT=3306
DB_NAME=bikesdb
DB_USER=admin
DB_PASS=Goelaparna15
EOF

# Secure environment file
chown apache:apache /var/www/html/.env
chmod 600 /var/www/html/.env

# Ownership
chown -R apache:apache /var/www/html

# Permissions
find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;

# Health check endpoint
if [ ! -f /var/www/html/health.php ]; then
cat > /var/www/html/health.php <<EOF
<?php
http_response_code(200);
echo "Healthy";
EOF
fi

# Restart Apache
systemctl restart httpd

# Verify service
systemctl is-active --quiet httpd

echo "========== USER DATA COMPLETED =========="