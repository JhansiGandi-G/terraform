# data "aws_ami" "devops"{ 
#   most_recent      = true
#   owners           = ["973714476881"]

#   filter {
#     name   = "name"
#     values = ["Redhat-9-DevOps-Practice"]
#   }

#   filter {
#     name   = "root-device-type"
#     values = ["ebs"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }
# }


data "aws_ami" "devops"{
    most_recent = true
    owners = ["973714476881"]

    filter {
        name = "name"
        values = ["Redhat-9-DevOps-Practice"]

    }

    filter {
        name = "root-device-type"
        values = ["ebs"]
    }

    filter {
        name = "virtualization-type"
        values = ["hvm"]
    }
}

/* data "ami_instance" "terraform_instace" {
    instance_id = "i-08eec0de193d670ce"
} */