# ===========================================================
# Alarme de Orçamento — proteção contra custo esquecido ligado
# (ex.: Porteiro / NAT Gateway rodando por dias sem necessidade)
# ===========================================================
# Orçamento de conta inteira (sem cost_filter): mais simples e mais
# confiável do que filtrar por tag, que exige ativar a tag como
# "Cost Allocation Tag" no console de Billing e esperar até 24h
# para propagar antes de funcionar em filtros de custo.

resource "aws_budgets_budget" "alarme_custo" {
  name         = var.budget_name
  budget_type  = "COST"
  limit_amount = var.limit_amount
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  # Aviso cedo: metade do orçamento já consumido
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 50
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }

  # Orçamento estourado de fato
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }

  # Tendência do mês projeta estouro, mesmo antes de acontecer de fato
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }

  tags = merge(var.tags, {
    Name = var.budget_name
  })
}
