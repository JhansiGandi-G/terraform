
data "aws_ami" "devops"{
    most_recent = true
    owners = ["973714476881"]

    filter {
        name = "name"
        values = ["Redhat-9-DevOps-Practice"]

    }

    filter {
        name = "root-device-type"
        values = ["EBS"]
    }

    filter {
        name = "virtualization-type"
        values = ["hvm"]
    }
}

data "astaces" "terraform_instace" {
    instance_id = "i-08eec0de193d670ce"
}