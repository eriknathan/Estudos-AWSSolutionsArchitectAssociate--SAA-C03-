variable "portaria_subnet_id" {
  description = "ID da subnet da Portaria, onde o Apto da Portaria é criado"
  type        = string
}

variable "bloco_subnet_id" {
  description = "ID da subnet do Bloco Residencial, onde o Apto do Morador é criado"
  type        = string
}

variable "sg_portaria_id" {
  description = "ID da Fechadura (Security Group) do Apto da Portaria"
  type        = string
}

variable "sg_bloco_id" {
  description = "ID da Fechadura (Security Group) do Apto do Morador"
  type        = string
}

variable "instance_type" {
  description = "Tipo de instância dos Aptos (EC2)"
  type        = string
  default     = "t2.micro"
}

variable "tags" {
  description = "Tags comuns mescladas com o Name de cada recurso"
  type        = map(string)
  default     = {}
}
