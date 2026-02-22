# 1. VPC
resource "aws_vpc" "vpc-1" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "terro-vpc-1"
    managed_by = "${var.managed-by}"
  }
}
# 2. INTERNET GATEWAY
resource "aws_internet_gateway" "i-gw-1" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    Name = "terro-igw-1"
    managed_by = "${var.managed-by}"
  }
}

# 3. PUBLIC SUBNET 1 [ATTACH INTERNET GATWAY]
resource "aws_subnet" "pub-sub-1" {
  vpc_id     = aws_vpc.vpc-1.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "pub-sub-1"
    managed_by = "${var.managed-by}"
  }
}
# 4. PRIVATE SUBNET 1
resource "aws_subnet" "priv-sub-1" {
  vpc_id     = aws_vpc.vpc-1.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "priv-sub-1"
    managed_by = "${var.managed-by}"
  }
}

# 5. PUBLIC SUB-NET ROUTE 1
resource "aws_route_table" "pub-rt-1" {
  vpc_id = aws_vpc.vpc-1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.i-gw-1.id
  }

  tags = {
    Name = "pub-rt-1"
    managed_by = "${var.managed-by}"
  }
}

# 6. PRIVATE SUB-NET ROUTE 1
resource "aws_route_table" "priv-rt-1" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    Name = "priv-rt-1"
    managed_by = "${var.managed-by}"
  }
}

# 7. PUBLIC SUBNET 1 ASSOCIATION
resource "aws_route_table_association" "pub-sub-with-rt-1" {
  subnet_id      = aws_subnet.pub-sub-1.id
  route_table_id = aws_route_table.pub-rt-1.id
}

# 8. PRIVATE SUBNET 1 ASSOCIATION
resource "aws_route_table_association" "priv-sub-with-rt-1" {
  subnet_id      = aws_subnet.priv-sub-1.id
  route_table_id = aws_route_table.priv-rt-1.id
}

# 9. SECURITY GROUP 1 [ ANYWHERE]
resource "aws_security_group" "sec-grp-1" {
  name        = "secure-group-1"
  description = "Allow traffic from anywhere"
  vpc_id      = aws_vpc.vpc-1.id
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["192.168.29.249/32",aws_vpc.vpc-1.cidr_block]
  }
  ingress {
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  tags = {
    Name = "secure-group-1"
    managed_by = "${var.managed-by}"
  }

}
# 10. EC2 WEB1
resource "aws_instance" "web-1" {
  ami           = "${var.ami-type}"
  instance_type = "${var.instance-type}"
  vpc_security_group_ids = [ aws_security_group.sec-grp-1.id ]
  subnet_id     = aws_subnet.pub-sub-1.id
  associate_public_ip_address = "true"
  tags = {
    Name = "web-sever-1"
    managed_by = "${var.managed-by}"
  }
}
# 11. EC2 DB1
resource "aws_instance" "db-1" {
  ami           = "${var.ami-type}"
  instance_type = "${var.instance-type}"
  vpc_security_group_ids = [ aws_security_group.sec-grp-1.id]
  subnet_id     = aws_subnet.priv-sub-1.id
  associate_public_ip_address = "false"
  tags = {
    Name = "db-server-1"
    managed_by = "${var.managed-by}"
  }
}


# OUTPUT AREA HERE:
output "web-1-output-public" {
  value = aws_instance.web-1.public_ip
}

output "web-1-output-private" {
  value = aws_instance.web-1.private_ip
}

output "db-1-output" {
  value = aws_instance.db-1.private_ip
}