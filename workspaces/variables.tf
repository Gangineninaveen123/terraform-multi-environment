variable "project" {
    default = "roboshop"
}



#ami id
variable "ami_id" {
  type        = string #not mandatory
  default     = "ami-0220d79f3f480ecf5"
  description = "ami_id of join devops RHEL9" # not mandatory

}



#common_tagts

variable "common_tags" {
    default = {
        Project = "roboshop"
        Terraform = "true"
    }
}

variable "sg_name"{
    default = "allow-all-sg" #here one sg, i am not able to deletein security groups, so giving like this.ignore for now.
}

variable "sg_description" {
    default = "Allow all traffic"

}

variable "from_port"{
    default = 0
}

variable "to_port"{
    type = number # optional
    default = 0
}

variable "cidr_blocks"{
    type = list(string)
    default = ["0.0.0.0/0"]
}

variable "instances" {
    default = ["mongodb", "redis"]

}

variable "instance_type" {
    type = map(string)
    default = {
        Dev_Environment = "t3.micro"
        Prod_Environment = "t3.small"
    }
}