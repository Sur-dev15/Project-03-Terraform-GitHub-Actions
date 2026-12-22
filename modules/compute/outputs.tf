
output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.web.id
}

output "elastic_ip" {
  description = "EC2 Elastic IP"
  value       = aws_eip.web.public_ip
}

output "iam_role_name" {
  description = "EC2 IAM role name"
  value       = aws_iam_role.ec2_role.name
}
