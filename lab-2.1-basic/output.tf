output "ec2_public_ips" {
  description = "Public IP of lab EC2"
  value       = aws_instance.lab_ec2[*].public_ip
}