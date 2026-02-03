#!/bin/bash
set -e # Exit on error

# CREDENTIALS
PASSWORD=$(cat "$PASSWORD_FILE")

# Start MySQL temporarily
mysqld&

# Wait for MariaDB to be fully ready
until mysqladmin ping --silent; do
    sleep 1
done

# Secure and configure MariaDB
mysql <<EOF
-- Secure initialization
ALTER USER 'root'@'localhost' IDENTIFIED BY '$PASSWORD';
DELETE FROM mysql.user WHERE User='';
DELETE FROM mysql.user WHERE User='root' AND Host='%';
DROP DATABASE IF EXISTS test;
-- Wordpress setup
CREATE DATABASE IF NOT EXISTS $DB_NAME;
GRANT ALL ON $DB_NAME.* TO '$DB_USER'@'%' IDENTIFIED BY '$PASSWORD';
-- Update privileges
FLUSH PRIVILEGES;
EOF

# Stop MariaDB after configuration
mysqladmin shutdown

# Start MariaDB normally in the foreground
exec mysqld