variable "project" {
    default = "roboshop"
}

variable "environment" {
    # both the environments were kept in tfvars, in both prod and dev, so they ll overide these variables.....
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
    default = "allow-all"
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
    #routing to dev.tfvars/prod.tfvars
}