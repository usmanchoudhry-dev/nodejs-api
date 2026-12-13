#General
variable "environment" {
  type = string
}

variable "region" {
  type = string
}

#Networking
variable "cidr_block" {
  type = string
}

variable "private_subnet_1_cidr" {
  type = string
}

variable "private_subnet_2_cidr" {
  type = string
}

variable "availability_zone_1" {
  type = string
}

variable "availability_zone_2" {
  type = string
}

#RDS
variable "instance_class" {
  type = string
}

variable "allocated_storage" {
  type = number
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

#Lambda
variable "runtime" {
  type = string
}

variable "filename" {
  type = string
}

variable "memory_size" {
  type = number
}

variable "timeout" {
  type = number
}