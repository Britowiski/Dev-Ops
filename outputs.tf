
output "ip_publico_servidor" {
  description = "O endereço IP público do servidor com Docker"
  value       = aws_instance.meu_servidor.public_ip
}


output "ip_privado_servidor" {
  description = "O endereço IP privado (interno) do servidor"
  value       = aws_instance.meu_servidor.private_ip
}