# Definición de salida para mostrar la IP pública
output "public_ip" {
  value = var.public_ip_address # Asumiendo que se proporciona como variable
  description = "La IP pública del recurso"
}

# Si tienes un recurso específico como una instancia EC2, sería algo como:
# output "public_ip" {
#   value = aws_instance.example.public_ip
#   description = "La IP pública de la instancia EC2"
# }