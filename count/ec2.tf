resource "aws_instance" "example" {
  #count =10
  count = length(var.instances)
  ami           = var.ami_id
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = var.instances[count.index]
    Project = "roboshop"
  } 
  
}


resource "aws_security_group" "allow_tls" { # terraform account name 
  name        = var.sg_name # this is for AWS account
  description = var.sg_description 

  egress { # outbound 
    from_port        = var.sg_from_port
    to_port          = var.sg_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  ingress { # Inbound 
    from_port        = var.sg_from_port
    to_port          = var.sg_to_port
    protocol         = "-1"
    cidr_blocks      = var.cidr_blocks
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    name = "allow-all-terraform"
  }
}