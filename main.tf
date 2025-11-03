# Configuración de proveedores
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

# Variable para la IP pública (en un caso real, esto vendría de un recurso)
variable "public_ip" {
  description = "IP pública para la salida"
  type        = string
  default     = "1.2.3.4"  # Valor por defecto para demostración
}

# Definición de salida para la IP pública
output "public_ip_address" {
  description = "La IP pública del recurso"
  value       = var.public_ip
  sensitive   = false
}

# Data source para generar un nombre aleatorio de archivo
data "random_shuffle" "filename" {
  input        = ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "0", "1", "2", "3", "4", "5", "6", "7", "8", "9"]
  result_count = 10
}

# Generar archivo con nombre aleatorio que contiene la IP
resource "local_file" "ip_output" {
  content  = var.public_ip
  filename = "/workspace/${join("", data.random_shuffle.filename.result)}.txt"
}