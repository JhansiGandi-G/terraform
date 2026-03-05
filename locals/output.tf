
output "locals_output" {

    value = local.ec2-final-tags
    description = "Locals ouput" 

}

output "ec2_output" {
    value = aws_instance.example
    description = "Ec2 ouput"

}