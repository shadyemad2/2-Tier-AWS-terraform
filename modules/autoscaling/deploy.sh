#!/bin/bash
# Update packages and install httpd
dnf update -y
dnf install -y httpd unzip wget

# Enable and start httpd
systemctl enable httpd
systemctl start httpd

# Go to web root
cd /var/www/html || exit

# Download and unzip website template
wget https://www.tooplate.com/zip-templates/2135_mini_finance.zip
unzip -o 2135_mini_finance.zip
rm -f 2135_mini_finance.zip
rm -f index.html
mv 2135_mini_finance/* .
rm -rf 2135_mini_finance

# Fix permissions
chown -R apache:apache /var/www/html

# Restart httpd to apply changes
systemctl restart httpd
