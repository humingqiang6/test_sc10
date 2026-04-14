# Variáveis de entrada para o usuário

variable "region" {
  description = "Região da AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Ambiente de deploy (dev, staging, production)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "production"], var.environment)
    error_message = "O ambiente deve ser dev, staging ou production."
  }
}

variable "instance_type" {
  description = "Tipo da instância EC2"
  type        = string
  default     = "t3.micro"
}

variable "enable_monitoring" {
  description = "Habilita monitoramento detalhado"
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags aplicadas aos recursos"
  type        = map(string)
  default     = {}
}

variable "allowed_cidr_blocks" {
  description = "Lista de blocos CIDR permitidos para acesso"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "max_capacity" {
  description = "Capacidade máxima do Auto Scaling Group"
  type        = number
  default     = 5
  validation {
    condition     = var.max_capacity > 0
    error_message = "A capacidade máxima deve ser maior que zero."
  }
}
