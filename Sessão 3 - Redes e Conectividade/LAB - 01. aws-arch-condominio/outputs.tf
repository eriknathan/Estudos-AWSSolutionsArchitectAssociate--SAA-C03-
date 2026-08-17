output "vpc_id" {
  value = module.network.vpc_id
}

output "portaria_subnet_id" {
  value = module.network.portaria_subnet_id
}

output "bloco_residencial_subnet_id" {
  value = module.network.bloco_subnet_id
}

output "apto_portaria_id" {
  description = "Instance ID — use com `aws ssm start-session --target`"
  value       = module.compute.apto_portaria_id
}

output "apto_portaria_public_ip" {
  value = module.compute.apto_portaria_public_ip
}

output "apto_morador_id" {
  description = "Instance ID — use com `aws ssm start-session --target`"
  value       = module.compute.apto_morador_id
}

output "apto_morador_private_ip" {
  value = module.compute.apto_morador_private_ip
}

output "porteiro_elastic_ip" {
  value = module.nat.eip_public_ip
}

output "budget_name" {
  value = module.budget.budget_name
}
