output "vpc_id" {
  description = "ID de la VPC epam-lab-vpc"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs de las subredes públicas (10.0.1.0/24, 10.0.2.0/24)"
  value       = module.vpc.public_subnets
}

output "private_subnet_ids" {
  description = "IDs de las subredes privadas (10.0.101.0/24, 10.0.102.0/24)"
  value       = module.vpc.private_subnets
}

output "igw_id" {
  description = "ID del Internet Gateway"
  value       = module.vpc.igw_id
}