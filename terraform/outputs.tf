output "floci_ec2_instance_id" {
  description = "ID da EC2"
  value       = aws_instance.api.id
}

output "floci_ec2_container_name" {
  description = "Nome do container"
  value       = "floci-ec2-${aws_instance.api.id}"
}

output "floci_ec2_ssh_target" {
  description = "Host SSH"
  value       = "root@localhost -p ${var.floci_ec2_ssh_port}"
}

output "local_rds_container_name" {
  description = "Container local que representa o RDS"
  value       = docker_container.rds.name
}

output "db_host" {
  description = "Host do banco usado pela API dentro da rede Docker"
  value       = "rds"
}

output "db_port" {
  description = "Porta do banco"
  value       = 5432
}

output "db_name" {
  description = "Nome do banco"
  value       = var.db_name
}

output "db_username" {
  description = "Usuario do banco"
  value       = var.db_username
}

output "api_internal_url" {
  description = "URL interna da API"
  value       = "http://api:${var.api_port}"
}

output "gateway_url" {
  description = "URL do gateway"
  value       = "http://localhost:${var.gateway_port}"
}

output "docker_network_name" {
  description = "Rede Docker"
  value       = docker_network.app.name
}