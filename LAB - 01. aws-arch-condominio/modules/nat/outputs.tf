output "nat_gateway_id" {
  value = aws_nat_gateway.porteiro.id
}

output "eip_public_ip" {
  value = aws_eip.cracha_porteiro.public_ip
}
