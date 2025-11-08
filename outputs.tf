output "public_ip" {
  description = "Public IP of EC2 instance"
  value       = aws_instance.thejus_ec2.public_ip
}

output "public_dns" {
  description = "Public DNS name"
  value       = aws_instance.thejus_ec2.public_dns
}

output "key_name" {
  description = "AWS key pair name created"
  value       = aws_key_pair.thejus_key.key_name
}