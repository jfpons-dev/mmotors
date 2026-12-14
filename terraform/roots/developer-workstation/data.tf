# Look up the existing VPC managed by the application root.
data "aws_vpc" "main" {
  tags = {
    Name = "mmotors-prod-vpc"
  }
}

# Look up the existing private subnet for the developer workstation.
data "aws_subnet" "dev" {
  vpc_id = data.aws_vpc.main.id

  tags = {
    Name = "dev-a"
  }
}

# Look up the existing security group for the developer workstation.
data "aws_security_group" "dev" {
  vpc_id = data.aws_vpc.main.id

  tags = {
    Name = "SG-DEV"
  }
}