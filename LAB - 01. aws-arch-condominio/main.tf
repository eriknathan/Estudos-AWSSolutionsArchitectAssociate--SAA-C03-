# ===========================================================
# Condomínio AWS
# ===========================================================
# Ver providers.tf (terraform + provider), variables.tf (inputs)
# e outputs.tf (saídas). Cada módulo corresponde a um lab:
#   modules/network  -> Lab 1 (VPC, Subnets, IGW, Route Tables)
#   modules/security -> Lab 2 (Security Groups, Network ACLs)
#   modules/compute  -> Lab 2 (Instâncias EC2)
#   modules/nat      -> Lab 3 (NAT Gateway, Elastic IP)
#   modules/budget   -> Alarme de orçamento (AWS Budgets), independente dos labs

module "network" {
  source = "./modules/network"

  tags = local.common_tags
}

module "security" {
  source = "./modules/security"

  vpc_id               = module.network.vpc_id
  my_ip                = var.my_ip
  portaria_subnet_id   = module.network.portaria_subnet_id
  bloco_subnet_id      = module.network.bloco_subnet_id
  portaria_subnet_cidr = module.network.portaria_subnet_cidr
  tags                 = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  portaria_subnet_id = module.network.portaria_subnet_id
  bloco_subnet_id    = module.network.bloco_subnet_id
  sg_portaria_id     = module.security.sg_portaria_id
  sg_bloco_id        = module.security.sg_bloco_id
  tags               = local.common_tags
}

module "nat" {
  source = "./modules/nat"

  portaria_subnet_id = module.network.portaria_subnet_id
  rt_bloco_id        = module.network.rt_bloco_id
  tags               = local.common_tags

  # Garante que o Portão da Rua (IGW) e a rota pública já existam
  # antes de criar o Porteiro (NAT Gateway) — requisito da AWS.
  depends_on = [module.network]
}

module "budget" {
  source = "./modules/budget"

  alert_email  = var.budget_alert_email
  limit_amount = var.budget_limit_usd
  tags         = local.common_tags
}
