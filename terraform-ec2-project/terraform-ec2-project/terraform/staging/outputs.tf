output "instance_id" {
  value = module.ec2.instance_id
}

output "private_ip" {
  value = module.ec2.private_ip
}

output "security_group_id" {
  value = module.ec2.security_group_id
}

output "ami_id" {
  value = module.ec2.ami_id
}
