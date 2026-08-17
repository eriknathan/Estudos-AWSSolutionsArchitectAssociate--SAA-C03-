data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# ===========================================================
# Zelador — IAM Role + Instance Profile para acesso via Session
# Manager, sem chave física (key pair). O Zelador tem uma credencial
# central (IAM) que o Sistema (SSM) verifica para liberar entrada em
# qualquer apto, sem precisar da chave do morador.
# ===========================================================

data "aws_iam_policy_document" "zelador_assume_role" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "zelador" {
  name               = "Lab-Zelador-SSM-Role"
  assume_role_policy = data.aws_iam_policy_document.zelador_assume_role.json

  tags = merge(var.tags, {
    Name = "Lab-Zelador-SSM-Role"
  })
}

resource "aws_iam_role_policy_attachment" "zelador_ssm" {
  role       = aws_iam_role.zelador.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "zelador" {
  name = "Lab-Zelador-SSM-Profile"
  role = aws_iam_role.zelador.name

  tags = merge(var.tags, {
    Name = "Lab-Zelador-SSM-Profile"
  })
}

# ===========================================================
# LAB 2 — Apto da Portaria e Apto do Morador
# ===========================================================

resource "aws_instance" "apto_portaria" {
  ami                         = data.aws_ami.amazon_linux.id
  instance_type               = var.instance_type
  subnet_id                   = var.portaria_subnet_id
  vpc_security_group_ids      = [var.sg_portaria_id]
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.zelador.name

  tags = merge(var.tags, {
    Name = "Lab-Apto-Portaria"
  })
}

resource "aws_instance" "apto_morador" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.bloco_subnet_id
  vpc_security_group_ids = [var.sg_bloco_id]
  iam_instance_profile   = aws_iam_instance_profile.zelador.name

  tags = merge(var.tags, {
    Name = "Lab-Apto-Morador"
  })
}
