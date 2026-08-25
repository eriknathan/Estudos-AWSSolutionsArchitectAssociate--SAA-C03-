variable "alert_email" {
  description = "E-mail que recebe os alertas de orçamento (AWS Budgets envia um e-mail de confirmação após o apply — é preciso clicar no link para os alertas passarem a chegar)"
  type        = string
}

variable "limit_amount" {
  description = "Limite mensal de orçamento, em USD"
  type        = string
  default     = "5"
}

variable "budget_name" {
  description = "Nome do orçamento no AWS Budgets"
  type        = string
  default     = "Lab-Condominio-Orcamento"
}

variable "tags" {
  description = "Tags comuns mescladas com o Name do recurso"
  type        = map(string)
  default     = {}
}
