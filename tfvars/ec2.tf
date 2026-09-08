resource "aws_instance" "roboshop" {

  # the belows, which is dependent on var, its created in varaibles folder
  ami           = var.ami_id  # left side, its terraform syntax, right side our istam
  # by usung count based loops, we can give how many number of instances can be created
  count = length(var.instances) # in variables, we have declared the instances
  instance_type = var.instance_type
  # here, in sequrity group, it ll take downside inbound and outbound , id's and creates them.
  vpc_security_group_ids = [ aws_security_group.allow-all.id]

  # tags is the name of the instances

  tags = merge(
    var.common_tags,
    {
      Name = "${var.project}-${var.instances[count.index]}-${var.environment}" # name like [roboshop-mangodb-dev/prod]
      Component = var.instances[count.index] # mongodb like that
      Environment = var.environment  #prod/dev
    }
  )
}

#allow all sg
# sequrity group and inpbound and out bound rules infra creation
resource "aws_security_group" "allow-all" {

    name        = "${var.sg_name}-${var.environment}-environment-example" #name we want name like [allow-all-dev-environment-example] #here allow-all-dev-environment one sg was there , that is not able to delete, thatlsy given like this-allow-all-dev-environment-example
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
        Name = "${var.project}-${var.sg_name}-${var.environment}" #name we want name like [roboshop-allow-all-dev]
      }
    )
}