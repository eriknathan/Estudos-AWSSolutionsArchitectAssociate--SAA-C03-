output "vpc_id" {
  value = aws_vpc.condominio.id
}

output "portaria_subnet_id" {
  value = aws_subnet.portaria.id
}

output "portaria_subnet_cidr" {
  value = aws_subnet.portaria.cidr_block
}

output "bloco_subnet_id" {
  value = aws_subnet.bloco_residencial.id
}

output "bloco_subnet_cidr" {
  value = aws_subnet.bloco_residencial.cidr_block
}

output "igw_id" {
  value = aws_internet_gateway.portao_rua.id
}

output "rt_portaria_id" {
  value = aws_route_table.rt_portaria.id
}

output "rt_bloco_id" {
  value = aws_route_table.rt_bloco.id
}
