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

output "classic_elb_dns_name" {
  description = "DNS público del Classic Load Balancer"
  value       = aws_elb.lab_elb.dns_name
}

output "classic_elb_name" {
  description = "Nombre del Classic Load Balancer creado"
  value       = aws_elb.lab_elb.name
}

output "classic_elb_instances" {
  description = "Instancias EC2 asociadas al Classic Load Balancer"
  value       = aws_elb.lab_elb.instances
}