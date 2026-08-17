output "sg_portaria_id" {
  value = aws_security_group.fechadura_portaria.id
}

output "sg_bloco_id" {
  value = aws_security_group.fechadura_bloco.id
}

output "nacl_portaria_id" {
  value = aws_network_acl.muro_portaria.id
}

output "nacl_bloco_id" {
  value = aws_network_acl.muro_bloco.id
}
