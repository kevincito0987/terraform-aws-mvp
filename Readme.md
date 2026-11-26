# EPAM Terraform Lab - AWS VPC

![AWS VPC Architecture - Task 2](https://i.imgur.com/kzpi2z7.jpeg)

## Arquitectura (Task 2)
* **VPC:** `epam-lab-vpc` (`10.0.0.0/16`) en `us-east-1`
* **Subredes públicas:** `10.0.1.0/24` (`us-east-1a`) y `10.0.2.0/24` (`us-east-1b`) con salida a Internet vía **Internet Gateway**[cite: 16]
* **Subredes privadas:** `10.0.101.0/24` (`us-east-1a`) y `10.0.102.0/24` (`us-east-1b`) sin **NAT Gateway**[cite: 16]