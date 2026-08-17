locals {
  project     = "lab-condominio"
  environment = "lab"

  # Tags comuns, propagadas para todos os módulos via var.tags e
  # mescladas com o Name específico de cada recurso (merge(var.tags, {...})).
  common_tags = {
    Project     = local.project
    Environment = local.environment
    ManagedBy   = "terraform"
  }
}
