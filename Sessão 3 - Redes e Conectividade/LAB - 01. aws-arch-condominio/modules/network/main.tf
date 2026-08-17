# ===========================================================
# LAB 1 — Condomínio, Portaria, Bloco Residencial, Portão, Guias de Trânsito
# ===========================================================

resource "aws_vpc" "condominio" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.tags, {
    Name = "Lab-Condominio"
  })
}

resource "aws_subnet" "portaria" {
  vpc_id                  = aws_vpc.condominio.id
  cidr_block              = var.portaria_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = merge(var.tags, {
    Name = "Lab-Portaria"
  })
}

resource "aws_subnet" "bloco_residencial" {
  vpc_id            = aws_vpc.condominio.id
  cidr_block        = var.bloco_cidr
  availability_zone = var.availability_zone

  tags = merge(var.tags, {
    Name = "Lab-Bloco-Residencial"
  })
}

resource "aws_internet_gateway" "portao_rua" {
  vpc_id = aws_vpc.condominio.id

  tags = merge(var.tags, {
    Name = "Lab-Portao-Rua"
  })
}

resource "aws_route_table" "rt_portaria" {
  vpc_id = aws_vpc.condominio.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.portao_rua.id
  }

  tags = merge(var.tags, {
    Name = "Lab-RT-Portaria"
  })
}

resource "aws_route_table_association" "portaria_assoc" {
  subnet_id      = aws_subnet.portaria.id
  route_table_id = aws_route_table.rt_portaria.id
}

resource "aws_route_table" "rt_bloco" {
  vpc_id = aws_vpc.condominio.id
  # Rota para o Porteiro adicionada pelo módulo NAT (Lab 3), via aws_route.bloco_to_porteiro

  tags = merge(var.tags, {
    Name = "Lab-RT-Bloco"
  })
}

resource "aws_route_table_association" "bloco_assoc" {
  subnet_id      = aws_subnet.bloco_residencial.id
  route_table_id = aws_route_table.rt_bloco.id
}
