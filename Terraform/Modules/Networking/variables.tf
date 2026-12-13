variable "cidr_block" {
  description = "Defines the VPC CIDR"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}


variable "private_subnet_1_cidr" {
  description = "CIDR for private subnet 1"
  type        = string
}

variable "private_subnet_2_cidr" {
  description = "CIDR for private subnet 2"
  type        = string
}

variable "availability_zone_1" {
  description = "AWS AZ for subnet 1"
  type        = string
}

variable "availability_zone_2" {
  description = "AWS AZ for subnet 2"
  type        = string
}