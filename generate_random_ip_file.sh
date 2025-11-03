#!/bin/bash

# Script para simular la funcionalidad de Terraform de guardar una IP pública en un archivo con nombre aleatorio

# Generar una IP pública aleatoria para demostración
IP_PUBLICA=$(printf "%d.%d.%d.%d" $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256)) $((RANDOM % 256)))

# Generar un nombre de archivo aleatorio de 10 caracteres (letras y números)
NOMBRE_ALEATORIO=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 10 | head -n 1)

# Nombre del archivo con extensión
NOMBRE_ARCHIVO="${NOMBRE_ALEATORIO}.txt"

# Guardar la IP en el archivo
echo "$IP_PUBLICA" > "$NOMBRE_ARCHIVO"

# Mostrar mensaje de confirmación
echo "IP pública: $IP_PUBLICA"
echo "Archivo generado: $NOMBRE_ARCHIVO"

# Mostrar la salida como lo haría Terraform
echo ""
echo "Outputs:"
echo "public_ip_address = $IP_PUBLICA"