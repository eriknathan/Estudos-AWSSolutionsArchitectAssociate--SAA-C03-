# ===========================================================
# LAB 3 — Porteiro (NAT Gateway) e Crachá (Elastic IP)
# ===========================================================
# O Porteiro depende do módulo network já ter o Portão da Rua (IGW)
# e a rota pública associada — isso é garantido pelo depends_on
# no bloco module.nat, no main.tf raiz.

resource "aws_eip" "cracha_porteiro" {
  domain = "vpc"

  tags = merge(var.tags, {
    Name = "Lab-Cracha-Porteiro"
  })
}

resource "aws_nat_gateway" "porteiro" {
  allocation_id = aws_eip.cracha_porteiro.id
  subnet_id     = var.portaria_subnet_id

  tags = merge(var.tags, {
    Name = "Lab-Porteiro"
  })
}

resource "aws_route" "bloco_to_porteiro" {
  route_table_id         = var.rt_bloco_id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.porteiro.id
}
