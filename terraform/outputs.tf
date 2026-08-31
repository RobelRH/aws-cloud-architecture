output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id
  ]
}

output "private_app_subnet_ids" {
  description = "IDs of the private application subnets"
  value = [
    aws_subnet.private_app_a.id,
    aws_subnet.private_app_b.id
  ]
}

output "private_db_subnet_ids" {
  description = "IDs of the private database subnets"
  value = [
    aws_subnet.private_db_a.id,
    aws_subnet.private_db_b.id
  ]
}

output "app_security_group_id" {
  description = "Security group ID for application servers"
  value       = aws_security_group.app.id
}

output "database_security_group_id" {
  description = "Security group ID for the PostgreSQL database"
  value       = aws_security_group.database.id
}

output "app_public_ip" {
  description = "Public IPv4 address of the application instance"
  value       = aws_instance.app.public_ip
}

output "app_url" {
  description = "URL of the deployed application"
  value       = "http://${aws_instance.app.public_ip}"
}

output "database_endpoint" {
  description = "RDS PostgreSQL endpoint"
  value       = aws_db_instance.postgres.address
}

output "load_balancer_url" {
  description = "Public URL of the Application Load Balancer"
  value       = "http://${aws_lb.app.dns_name}"
}