output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.cmtr-n4gamer9-ec2.public_ip
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.cmtr-n4gamer9-ec2.id
}

output "key_pair_name" {
  description = "Name of the SSH key pair"
  value       = aws_key_pair.cmtr-n4gamer9-keypair.key_name
}