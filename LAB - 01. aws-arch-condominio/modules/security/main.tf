# ===========================================================
# LAB 2 — Fechaduras (Security Groups) e Muros (Network ACLs)
# ===========================================================

resource "aws_security_group" "fechadura_portaria" {
  name        = "Lab-Fechadura-Portaria"
  description = "Fechadura do apto da portaria"
  vpc_id      = var.vpc_id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "Lab-Fechadura-Portaria"
  })
}

resource "aws_security_group" "fechadura_bloco" {
  name        = "Lab-Fechadura-Bloco"
  description = "Fechadura do apto do morador"
  vpc_id      = var.vpc_id

  ingress {
    description     = "SSH somente da fechadura da portaria"
    from_port       = 22
    to_port         = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.fechadura_portaria.id]
  }

  ingress {
    description     = "App porta 8080 somente da fechadura da portaria"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.fechadura_portaria.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "Lab-Fechadura-Bloco"
  })
}

resource "aws_network_acl" "muro_portaria" {
  vpc_id     = var.vpc_id
  subnet_ids = [var.portaria_subnet_id]

  ingress {
    rule_no    = 100
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.my_ip
    from_port  = 22
    to_port    = 22
  }

  ingress {
    rule_no    = 110
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  ingress {
    rule_no    = 120
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }

  egress {
    rule_no    = 100
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 80
    to_port    = 80
  }

  egress {
    rule_no    = 110
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 443
    to_port    = 443
  }

  egress {
    rule_no    = 120
    protocol   = "tcp"
    action     = "allow"
    cidr_block = "0.0.0.0/0"
    from_port  = 1024
    to_port    = 65535
  }

  tags = merge(var.tags, {
    Name = "Lab-Muro-Portaria"
  })
}

resource "aws_network_acl" "muro_bloco" {
  vpc_id     = var.vpc_id
  subnet_ids = [var.bloco_subnet_id]

  ingress {
    rule_no    = 100
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.portaria_subnet_cidr
    from_port  = 22
    to_port    = 22
  }

  ingress {
    rule_no    = 110
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.portaria_subnet_cidr
    from_port  = 1024
    to_port    = 65535
  }

  egress {
    rule_no    = 100
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.portaria_subnet_cidr
    from_port  = 1024
    to_port    = 65535
  }

  # Regras 110/120 liberam saída HTTP/HTTPS em direção ao Porteiro
  # (que vive na Portaria, módulo NAT — Lab 3)
  egress {
    rule_no    = 110
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.portaria_subnet_cidr
    from_port  = 80
    to_port    = 80
  }

  egress {
    rule_no    = 120
    protocol   = "tcp"
    action     = "allow"
    cidr_block = var.portaria_subnet_cidr
    from_port  = 443
    to_port    = 443
  }

  tags = merge(var.tags, {
    Name = "Lab-Muro-Bloco"
  })
}
