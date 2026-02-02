provider "aws" {
  region = var.region
}


resource "aws_vpc" "main_vpc" {
  cidr_block = var.vpc_cidr
}





resource "aws_subnet" "subnet1" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "${var.project_name}-pub-Subnet1"
  }
}

resource "aws_subnet" "subnet2" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "${var.project_name}-pub-Subnet2"
  }
}

resource "aws_subnet" "subnet3" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.3.0/24"
  availability_zone = "eu-north-1c"
  tags = {
    Name = "${var.project_name}-pub-Subnet3"
  }
}


resource "aws_subnet" "private_subnet1" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.4.0/24"
  availability_zone = "eu-north-1a"
  tags = {
    Name = "${var.project_name}-prv-Subnet1"
  }
}

resource "aws_subnet" "private_subnet2" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.5.0/24"
  availability_zone = "eu-north-1b"
  tags = {
    Name = "${var.project_name}-prv-Subnet2"
  }
}

resource "aws_subnet" "private_subnet3" {
  vpc_id            = aws_vpc.main_vpc.id
  cidr_block        = "10.0.6.0/24"
  availability_zone = "eu-north-1c"
  tags = {
    Name = "${var.project_name}-prv-Subnet3"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main_vpc.id
}

resource "aws_eip" "nat_eip_1" {
  domain = "vpc"
}

resource "aws_eip" "nat_eip_2" {
  domain = "vpc"
}

resource "aws_eip" "nat_eip_3" {
  domain = "vpc"
}





resource "aws_nat_gateway" "nat_subnet1" {

  allocation_id = aws_eip.nat_eip_1.id
  subnet_id     = aws_subnet.subnet1.id
  #aws_subnet.subnet2,aws_subnet.subnet3]

  tags = {
    Name = "gw NAT"
  }


  depends_on = [aws_internet_gateway.gw]
}

resource "aws_nat_gateway" "nat_subnet2" {

  allocation_id = aws_eip.nat_eip_2.id
  subnet_id     = aws_subnet.subnet2.id
  #aws_subnet.subnet2,aws_subnet.subnet3]

  tags = {
    Name = "gw NAT"
  }


  depends_on = [aws_internet_gateway.gw]
}






resource "aws_nat_gateway" "nat_subnet3" {

  allocation_id = aws_eip.nat_eip_3.id
  subnet_id     = aws_subnet.subnet3.id
  #aws_subnet.subnet2,aws_subnet.subnet3]

  tags = {
    Name = "gw NAT"
  }


  depends_on = [aws_internet_gateway.gw]
}



resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.main_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = { Name = "Public-RT" }
}

resource "aws_route_table_association" "public_assoc_1" {
  subnet_id      = aws_subnet.subnet1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  subnet_id      = aws_subnet.subnet2.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_3" {
  subnet_id      = aws_subnet.subnet3.id
  route_table_id = aws_route_table.public_rt.id
}

# --- Private Route Table for AZ 1 ---
resource "aws_route_table" "private_rt_1" {
  vpc_id = aws_vpc.main_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_subnet1.id

  }
  tags = { Name = "Private-RT-1" }
}

resource "aws_route_table_association" "private_assoc_1" {
  subnet_id      = aws_subnet.private_subnet1.id
  route_table_id = aws_route_table.private_rt_1.id
}

# --- Private Route Table for AZ 2 ---
resource "aws_route_table" "private_rt_2" {
  vpc_id = aws_vpc.main_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_subnet2.id


  }
  tags = { Name = "Private-RT-2" }
}

resource "aws_route_table_association" "private_assoc_2" {
  subnet_id      = aws_subnet.private_subnet2.id
  route_table_id = aws_route_table.private_rt_2.id
}

# --- Private Route Table for AZ 3 ---
resource "aws_route_table" "private_rt_3" {
  vpc_id = aws_vpc.main_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat_subnet3.id
  }
  tags = { Name = "Private-RT-3" }
}

resource "aws_route_table_association" "private_assoc_3" {
  subnet_id      = aws_subnet.private_subnet3.id
  route_table_id = aws_route_table.private_rt_3.id
}