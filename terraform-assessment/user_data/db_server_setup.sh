#!/bin/bash

# Update all packages
yum update -y

# Install PostgreSQL 14
sudo amazon-linux-extras enable postgresql14
yum install -y postgresql postgresql-server

# Initialize PostgreSQL
postgresql-setup --initdb

# Start PostgreSQL
systemctl start postgresql
systemctl enable postgresql

# Configure PostgreSQL
sudo -u postgres cat >> /var/lib/pgsql/data/pg_hba.conf <<EOF
host    all             all             10.0.0.0/16            md5
EOF

# Listen on all interfaces
sudo -u postgres sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/" /var/lib/pgsql/data/postgresql.conf

# Restart PostgreSQL
systemctl restart postgresql

# Create database and user
sudo -u postgres psql <<EOF
CREATE DATABASE techcorp_db;
CREATE USER techcorp_user WITH PASSWORD 'SecurePassword123!';
GRANT ALL PRIVILEGES ON DATABASE techcorp_db TO techcorp_user;
EOF

# Enable password authentication for SSH
sed -i 's/PasswordAuthentication no/PasswordAuthentication yes/' /etc/ssh/sshd_config
systemctl restart sshd
echo 'ec2-user:TechCorp2024!' | chpasswd