#!/bin/bash

# Script para guardar la IP pública en un archivo con nombre aleatorio
# En un entorno real, obtendrías la IP pública de la salida de Terraform
# Por ejemplo: terraform output -raw public_ip

# Simulando la obtención de la IP pública
PUBLIC_IP="203.0.113.10"  # Esta sería reemplazada por la salida real de Terraform

# Generar un nombre de archivo aleatorio
RANDOM_FILENAME=$(mktemp --suffix=.txt)

# Guardar la IP pública en el archivo
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "La IP pública $PUBLIC_IP ha sido guardada en el archivo: $RANDOM_FILENAME"