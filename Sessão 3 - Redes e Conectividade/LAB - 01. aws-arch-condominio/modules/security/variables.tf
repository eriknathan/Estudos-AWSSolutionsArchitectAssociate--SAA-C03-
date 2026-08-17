variable "vpc_id" {
  description = "ID do Condomínio (VPC)"
  type        = string
}

variable "my_ip" {
  description = "Seu IP público no formato x.x.x.x/32, para liberar SSH"
  type        = string
}

variable "portaria_subnet_id" {
  description = "ID da subnet da Portaria, para associar o Muro (NACL)"
  type        = string
}

variable "bloco_subnet_id" {
  description = "ID da subnet do Bloco Residencial, para associar o Muro (NACL)"
  type        = string
}

variable "portaria_subnet_cidr" {
  description = "CIDR da subnet da Portaria, usado nas regras do Muro do Bloco"
  type        = string
}

variable "tags" {
  description = "Tags comuns mescladas com o Name de cada recurso"
  type        = map(string)
  default     = {}
}
