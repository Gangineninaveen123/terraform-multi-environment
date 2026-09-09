resource "aws_instance" "roboshop" {

  # the belows, which is dependent on var, its created in varaibles folder
  ami           = var.ami_id  # left side, its terraform syntax, right side our istam
  # by usung count based loops, we can give how many number of instances can be created
  count = length(var.instances) # in variables, we have declared the instances
  #instance_type-> here, in lookup function, var.instance_type is map and terraform.workspace is key [in git bash, for terraform.workspace ,if you are in the dev-environment, here in terraform.workspace , the key as dev-environment, if in gitbash as prod, , so here key as prod.]
  instance_type = lookup(var.instance_type,terraform.workspace) #t3.micro/t3.small[when we select terraform.workspace in cmd if its in prod_Environment, it takes the value of instance type of it, and for Dev_Environment is also same.]
  # here, in sequrity group, it ll take downside inbound and outbound , id's and creates them.
  vpc_security_group_ids = [ aws_security_group.allow-all.id]

  # tags is the name of the instances

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.instances[count.index]}-${terraform.workspace}" # name like [roboshop-mangodb-dev-environment/prod-environment]
      Component = var.instances[count.index] # mongodb like that
      Environment = terraform.workspace  #dev-environment/prod-environment
    }
  )
}

#allow all sg
# sequrity group and inpbound and out bound rules infra creation
resource "aws_security_group" "allow-all" {

    name        = "${var.sg_name}-${terraform.workspace}" #name we want name like [allow-all-dev]
    description = var.sg_description

    ingress {

        from_port        = var.from_port
        to_port          = var.to_port
        protocol         = "-1"
        cidr_blocks      = var.cidr_blocks
        ipv6_cidr_blocks = ["::/0"]
    }

    egress {

        from_port        = var.from_port
        to_port          = var.to_port
        protocol         = "-1"
        cidr_blocks      = var.cidr_blocks
        ipv6_cidr_blocks = ["::/0"]
    }

    tags = merge(
      var.common_tags,
      {
        Name = "${var.project}-${var.sg_name}-${terraform.workspace}" #name we want name like [roboshop-allow-all-dev-environment/prod-environment]
      }
    )
}