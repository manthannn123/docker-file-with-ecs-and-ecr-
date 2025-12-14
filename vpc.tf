resource "aws_vpc" "docker_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name : "docker-vpc"
  }

}
resource "aws_internet_gateway" "docker_igw" {
  vpc_id = aws_vpc.docker_vpc.id

  tags = {
    Name = "docker-igw"
  }

}

resource "aws_subnet" "docker_subnet1" {
  vpc_id                  = aws_vpc.docker_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"

}

resource "aws_subnet" "docker_subnet2" {
  vpc_id                  = aws_vpc.docker_vpc.id
  cidr_block              = "10.0.2.0/24"
  map_public_ip_on_launch = true
  availability_zone       = "${var.region}b"
}

resource "aws_route_table" "docker_rt" {
  vpc_id = aws_vpc.docker_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.docker_igw.id
  }

}

resource "aws_route_table_association" "aws_rt_assoc" {
  route_table_id = aws_route_table.docker_rt.id
  for_each = {
    "docker_subnet1" = aws_subnet.docker_subnet1
    "docker_subnet2" = aws_subnet.docker_subnet2
  }
  subnet_id = each.value.id

}


