variable "portaria_subnet_id" {
  description = "ID da subnet da Portaria, onde o Porteiro (NAT Gateway) é criado"
  type        = string
}

variable "rt_bloco_id" {
  description = "ID da Guia de Trânsito do Bloco, que recebe a rota para o Porteiro"
  type        = string
}

variable "tags" {
  description = "Tags comuns mescladas com o Name de cada recurso"
  type        = map(string)
  default     = {}
}
