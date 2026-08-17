variable "my_ip" {
  description = "Seu IP público no formato x.x.x.x/32, para liberar SSH nas Fechaduras/Muros (regra mantida para fins didáticos do Lab 2, mesmo sem uso via SSM)"
  type        = string
  # Ex: default = "203.0.113.10/32"
}

variable "budget_alert_email" {
  description = "E-mail que recebe os alertas do AWS Budgets"
  type        = string
}

variable "budget_limit_usd" {
  description = "Limite mensal do orçamento (AWS Budgets), em USD"
  type        = string
  default     = "5"
}
