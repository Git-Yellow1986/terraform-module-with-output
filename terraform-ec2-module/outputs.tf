# we can give any name for outputs

output "public_ip" {
  value = module.ec2.public_ip
}

output "private" {
  value = module.ec2.private_ip
}

output "inst_id" {
  value = module.ec2.instance_id
}
