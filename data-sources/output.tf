
output "ami_id" {
    value = data.aws_ami.devops.id
}

output "terrrom_instance_output"{
    value = data.astaces.terraform_instace
}