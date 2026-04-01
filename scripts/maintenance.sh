#!/bin/bash

echo "===== Maintenance serveur ====="
date

echo "Mise à jour des paquets..."
apt update -y

echo "Sauvegarde du site web..."
tar -czf /tmp/backup_site_$(date +%F).tar.gz /var/www/html

echo "Vérification du service nginx..."
systemctl status nginx --no-pager

echo "Ports ouverts :"
ss -tulnp

echo "Maintenance terminée."
