
locals {

    instance_name = "${var.name}-${var.environment}"
    instance_type = var.instance_type
    common_tags = {
        Project = "roboshop"
        Terraform = "true"
        Environment = "dev"
    }
    ec2-final-tags = merge(local.common_tags, var.ec2_tags)
    ami_id = data.aws_ami.devops.id

}