# variables.tf
variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}
variable "instance_type_web" {
  description = "Instance type for web servers"
  type        = string
  default     = "t3.micro"
}
variable "instance_type_db" {
  description = "Instance type for database server"
  type        = string
  default     = "t3.small"
}
variable "instance_type_bastion" {
  description = "Instance type for bastion host"
  type        = string
  default     = "t3.micro"
}
variable "key_name" {
  description = "EC2 Key Pair name for SSH access"
  type        = string
}
variable "my_ip" {
  description = "Your public IP address for SSH access (format: x.x.x.x/32)"
  type        = string
}