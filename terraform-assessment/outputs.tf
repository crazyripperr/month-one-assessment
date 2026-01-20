# outputs.tf
output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}
output "load_balancer_dns" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.web.dns_name
}
output "bastion_public_ip" {
  description = "Public IP of bastion host"
  value       = aws_eip.bastion.public_ip
}
output "web_server_1_private_ip" {
  description = "Private IP of web server 1"
  value       = aws_instance.web_1.private_ip
}
output "web_server_2_private_ip" {
  description = "Private IP of web server 2"
  value       = aws_instance.web_2.private_ip
}
output "database_private_ip" {
  description = "Private IP of database server"
  value       = aws_instance.database.private_ip
}