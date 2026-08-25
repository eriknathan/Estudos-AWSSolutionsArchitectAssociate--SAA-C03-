variable "vpc_cidr" {
  description = "CIDR block do Condomínio (VPC)"
  type        = string
  default     = "10.0.0.0/16"
}

variable "portaria_cidr" {
  description = "CIDR block da Portaria (subnet pública)"
  type        = string
  default     = "10.0.1.0/24"
}

variable "bloco_cidr" {
  description = "CIDR block do Bloco Residencial (subnet privada)"
  type        = string
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "AZ onde a Portaria e o Bloco Residencial serão criados"
  type        = string
  default     = "us-east-1a"
}

variable "tags" {
  description = "Tags comuns mescladas com o Name de cada recurso"
  type        = map(string)
  default     = {}
}
