output "ami_id" {
  value = data.aws_ami.amazon_linux.id
}

output "apto_portaria_id" {
  value = aws_instance.apto_portaria.id
}

output "apto_portaria_public_ip" {
  value = aws_instance.apto_portaria.public_ip
}

output "apto_morador_id" {
  value = aws_instance.apto_morador.id
}

output "apto_morador_private_ip" {
  value = aws_instance.apto_morador.private_ip
}
