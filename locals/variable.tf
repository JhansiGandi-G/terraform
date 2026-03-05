variable "ami_id" {
    type = string
    default = "ami-0220d79f3f480ecf5"
    description = "RHEL 9 Image"
}

# Map
variable "instances" {
    type = map
    default = {
        mongodb = "t3.micro"
        mysql = "t3.small"
        user = "t3.micro"
        shipping = "t3.small"
        frontend = "t3.micro"
    }
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

/* variable "instances" {
    type= list
    default = ["mongodb", "redis", "mysql", "rabbitmq", "catalogue", "user", "cart", "shipping", "payment", "frontend"]
}
 */
variable "zone_id"{
  type = string
  default = "Z00696641FTAXELNIN5SS"
}

variable "domain_name"{
  type = string
  default = "daws88s-jhansi.online"
}


variable "name"{

    type = string
    default = "locals"
}

variable "environment"{

    type = string
    default = "dev"
}

variable "ec2_tags"{

    default = {
        Name = "local-demo"
        Envionment = "prod"

    }

    
}