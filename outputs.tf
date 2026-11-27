output "ec2_instance_ids" {
  description = "IDs de las instancias EC2 creadas"
  value       = aws_instance.lab_instances[*].id
}

output "ec2_public_ips" {
  description = "IPs públicas asignadas a las instancias EC2"
  value       = aws_instance.lab_instances[*].public_ip
}

output "ec2_subnet_ids" {
  description = "IDs de las subredes donde se ubican las instancias EC2"
  value       = aws_instance.lab_instances[*].subnet_id
}