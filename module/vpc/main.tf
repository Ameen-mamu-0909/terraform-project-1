resource "aws_vpc" "hp" {
    cidr_block = var.vpc_cidr
    enable_dns_hostnames = true

    tags = merge (
        local.common_tags,
        var.vpc_tags,
        {
            Name= local.Name
        }
    )
} 

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.hp.id 
    tags = merge (
        local.common_tags,
        var.igw_tags,
        {
            Name= "${local.Name}-gateway"
        }
    )
}   

resource "aws_subnet" "public" {
    count = length(var.public_subnet_cidrs)
    vpc_id = aws_vpc.hp.id
    cidr_block = var.public_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]
    map_public_ip_on_launch =  true

    tags = {
        Name = "public-subnet-${count.index + 1}"
    }
}

resource "aws_subnet" "private" {
    count = length(var.private_subnet_cidrs)
    vpc_id = aws_vpc.hp.id
    cidr_block = var.private_subnet_cidrs[count.index]
    availability_zone = var.zone_ids[count.index]

    tags = {
        Name = "private-subnet-${count.index + 1}"
    }
}

resource "aws_route_table" "public" {
    vpc_id = aws_vpc.hp.id

    tags = {
        Name = "public-route-table"
    }
}

resource "aws_route_table" "private" {
    vpc_id = aws_vpc.hp.id

    tags = {
        Name = "private-route-table"
    }
}

resource "aws_route" "public_internet_access" {
    route_table_id = aws_route_table.public.id 
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}

resource "aws_route" "private_internet_access" {
    route_table_id = aws_route_table.private.id 
    destination_cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
}
resource "aws_route_table_association" "public_1" {
  subnet_id      = aws_subnet.public[0].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public_2" {
  subnet_id      = aws_subnet.public[1].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private_1" {
    subnet_id = aws_subnet.private[0].id
    route_table_id = aws_route_table.private.id
} 

resource "aws_route_table_association" "private_2" {
    subnet_id = aws_subnet.private[1].id
    route_table_id = aws_route_table.private.id
} 