# Definición de recurso de ejemplo (puede ser cualquier recurso que genere IP pública)
resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-instance"
  }
}

# Salida para mostrar la IP pública
output "public_ip" {
  value       = aws_instance.example.public_ip
  description = "IP pública de la instancia EC2"
}
