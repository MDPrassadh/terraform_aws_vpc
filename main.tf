resource "aws_vpc" "main" {                     # resource block to create a VPC in AWS.
  cidr_block         = var.vpc_cidr             # to specify the CIDR block for the VPC, we are using variable vpc_cidr which is defined in variables.tf file.
  enable_dns_support = var.enable_dns_hostnames # to enable DNS support for the VPC, we are using variable enable_dns_hostnames which is defined in variables.tf file.

  tags = merge(      # to merge multiple maps of tags into a single map that can be applied to the VPC resource.
    var.common_tags, # common_tags variable is defined in variables.tf file and it contains a map of tags that are common for all resources.
    var.vpc_tags,    # vpc_tags variable is defined in variables.tf file and it contains a map of tags that are specific to VPC resource.
    {
      "Name" = local.resource_name # local.resource_name is defined in locals.tf file and it contains a unique name for the resources by combining the project name and environment variables.
    }
  )
}

resource "aws_internet_gateway" "main" { # resource block to create an Internet Gateway in AWS.
  vpc_id = aws_vpc.main.id               # to specify the VPC ID to which the Internet Gateway will be attached, we are using the ID of the VPC resource created above.

  tags = merge(      # to merge multiple maps of tags into a single map that can be applied to the Internet Gateway resource.
    var.common_tags, # common_tags variable is defined in variables.tf file and it contains a map of tags that are common for all resources.
    var.igw_tags,    # igw_tags variable is defined in variables.tf file and it contains a map of tags that are specific to Internet Gateway resource.

    {                            # 
      Name = local.resource_name # local.resource_name is defined in locals.tf file and it contains a unique name for the resources by combining the project name and environment variables.
    }                            # 
  )
}

resource "aws_subnet" "public" {           # resource block to create public subnets in AWS.
  count = length(var.public_subnets_cidrs) # to specify the number of public subnets to create based on the length of the public_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the public subnets.

  vpc_id     = aws_vpc.main.id                       # to specify the VPC ID to which the public subnets will be associated, we are using the ID of the VPC resource created above.
  cidr_block = var.public_subnets_cidrs[count.index] # to specify the CIDR block for each public subnet, we are using the public_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the public subnets and we are accessing each CIDR block using the count.index.
  availability_zone = local.az_names[count.index] # to specify the availability zone for each public subnet, we are using the az_names local variable which is defined in locals.tf file and it contains a list of availability zone names in the region, we are accessing each availability zone name using the count.index. 
  map_public_ip_on_launch = true # to specify that instances launched in the public subnets should receive a public IP address by default.
  tags = merge(
    var.common_tags, # common_tags variable is defined in variables.tf file and it contains a map of tags that are common for all resources.
    var.public_subnets_tags, # public_subnets_tags variable is defined in variables.tf file and it contains a map of tags that are specific to public subnets resource.
    {
       Name = "${local.resource_name}-public-${local.az_names[count.index]}" # to create a unique name for each public subnet by combining the resource_name local variable, the string "public", and the availability zone name from the az_names local variable.  
    }
  )
}

resource "aws_subnet" "private" {           # resource block to create private subnets in AWS.
  count = length(var.private_subnets_cidrs) # to specify the number of private subnets to create based on the length of the private_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the private subnets.

  vpc_id     = aws_vpc.main.id                       # to specify the VPC ID to which the private subnets will be associated, we are using the ID of the VPC resource created above.
  cidr_block = var.private_subnets_cidrs[count.index] # to specify the CIDR block for each private subnet, we are using the private_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the private subnets and we are accessing each CIDR block using the count.index.
  availability_zone = local.az_names[count.index] # to specify the availability zone for each private subnet, we are using the az_names local variable which is defined in locals.tf file and it contains a list of availability zone names in the region, we are accessing each availability zone name using the count.index. 
  
  tags = merge(
    var.common_tags, # common_tags variable is defined in variables.tf file and it contains a map of tags that are common for all resources.
    var.private_subnets_tags, # private_subnets_tags variable is defined in variables.tf file and it contains a map of tags that are specific to private subnets resource.
    {
       Name = "${local.resource_name}-private-${local.az_names[count.index]}" # to create a unique name for each private subnet by combining the resource_name local variable, the string "private", and the availability zone name from the az_names local variable.  
    }
  )
}

resource "aws_subnet" "database" {           # resource block to create database subnets in AWS.
  count = length(var.database_subnets_cidrs) # to specify the number of database subnets to create based on the length of the database_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the database subnets.

  vpc_id     = aws_vpc.main.id                       # to specify the VPC ID to which the database subnets will be associated, we are using the ID of the VPC resource created above.
  cidr_block = var.database_subnets_cidrs[count.index] # to specify the CIDR block for each database subnet, we are using the database_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the database subnets and we are accessing each CIDR block using the count.index.
  availability_zone = local.az_names[count.index] # to specify the availability zone for each database subnet, we are using the az_names local variable which is defined in locals.tf file and it contains a list of availability zone names in the region, we are accessing each availability zone name using the count.index. 
  
  tags = merge(
    var.common_tags, # common_tags variable is defined in variables.tf file and it contains a map of tags that are common for all resources.
    var.database_subnets_tags, # database_subnets_tags variable is defined in variables.tf file and it contains a map of tags that are specific to database subnets resource.
    {
       Name = "${local.resource_name}-database-${local.az_names[count.index]}" # to create a unique name for each database subnet by combining the resource_name local variable, the string "database", and the availability zone name from the az_names local variable.  
    }
  )
}

# to create a DB Subnet Group in AWS, we are using the aws_db_subnets_group resource and we are associating it with the database subnets created above by specifying the subnet IDs using the aws_subnet.database resource and the splat operator (*).
resource "aws_db_subnet_group" "default" {  # resource block to create a DB Subnet Group in AWS.
  name       = local.resource_name # to create a unique name for the DB Subnet Group by combining the resource_name local variable and the string "db-subnet-group".
  subnet_ids = aws_subnet.database[*].id # to specify the subnet IDs to be included in the DB Subnet Group, we are using the IDs of the database subnets created above using the splat operator (*).
  
  tags = merge(
    var.common_tags,
    var.db_subnet_group_tags,
    {
        Name = local.resource_name # to create a unique name for the DB Subnet Group by combining the resource_name local variable and the string "db-subnet-group".
    } # db_subnet_group_tags variable is defined in variables.tf file and it contains a map of tags that are specific to DB subnet group resource.
  )
}

# creation of NAT gateway before that eip creation for NAT gateway.
resource "aws_eip" "nat" {
   domain = "vpc"  # to specify that the Elastic IPs should be associated with a VPC.
    tags = merge(
      var.common_tags,
      var.nat_eip_tags,  # nat_eip_tags variable is defined in variables.tf file and it contains a map of tags that are specific to NAT gateway Elastic IP resource.
      {
          Name = "${local.resource_name}-nat-eip" # to create a unique name for the NAT gateway Elastic IP by combining the resource_name local variable and the string "nat-eip".
      }
    )
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id     #  to specify the allocation ID of the Elastic IP to be associated with the NAT gateway, we are using the ID of the Elastic IP resource created above.
  subnet_id = aws_subnet.public[0].id   # to specify the subnet ID in which the NAT gateway will be created, we are using the ID of the first public subnet created above.
  tags = merge(
    var.common_tags,
    var.nat_gateway_tags,  #  nat_gateway_tags variable is defined in variables.tf file and it contains a map of tags that are specific to NAT gateway resource.
    {
        Name = local.resource_name  # to create a unique name for the NAT gateway by combining the resource_name local variable and the string "nat-gateway".
    }                               
  )
  depends_on = [aws_internet_gateway.main] # to ensure that the NAT gateway is created after the Internet Gateway, we are using the depends_on argument to specify the dependency on the Internet Gateway resource created above.
}

# public route table creation
resource "aws_route_table" "public" {  # resource block to create a public route table in AWS.
  vpc_id = aws_vpc.main.id             # to specify the VPC ID to which the public route table will be associated, we are using the ID of the VPC resource created above.

  tags = merge(
    var.common_tags,
    var.public_route_table_tags,       # public_route_table_tags variable is defined in variables.tf file and it contains a map of tags that are specific to public route table resource.
    {
        Name = "${local.resource_name}-public"      # to create a unique name for the public route table by combining the resource_name local variable and the string "public-rt".
    }
  )
}

# private route table creation
resource "aws_route_table" "private" {  # resource block to create a private route table in AWS.
  vpc_id = aws_vpc.main.id             # to specify the VPC ID to which the private route table will be associated, we are using the ID of the VPC resource created above.

  tags = merge(
    var.common_tags,
    var.private_route_table_tags,       # private_route_table_tags variable is defined in variables.tf file and it contains a map of tags that are specific to private route table resource.
    {
        Name = "${local.resource_name}-private"      # to create a unique name for the private route table by combining the resource_name local variable and the string "private-rt".
    }
  )
}

# database route table creation
resource "aws_route_table" "database" {  # resource block to create a database route table in AWS.
  vpc_id = aws_vpc.main.id             # to specify the VPC ID to which the database route table will be associated, we are using the ID of the VPC resource created above.

  tags = merge(
    var.common_tags,
    var.database_route_table_tags,       # database_route_table_tags variable is defined in variables.tf file and it contains a map of tags that are specific to database route table resource.
    {
        Name = "${local.resource_name}-database"      # to create a unique name for the database route table by combining the resource_name local variable and the string "database".
    }
  )
}

# Routes creation in public route table
resource "aws_route" "public_igw_access" {        # resource block to create a route in the public route table for internet access.
  route_table_id         = aws_route_table.public.id   # to specify the route table ID to which the route will be added, we are using the ID of the public route table created above.
  destination_cidr_block = "0.0.0.0/0"                 # to specify the destination CIDR block for the route, we are using "0.0.0.0/0" which represents all IP addresses in the internet. IGW is used as the target for this route to allow internet access for instances in the public subnets.
  gateway_id             = aws_internet_gateway.main.id # to specify the target for the route, we are using the ID of the Internet Gateway resource created above.
  depends_on = [aws_internet_gateway.main]               # to ensure that the route is created after the Internet Gateway, we are using the depends_on argument to specify the dependency on the Internet Gateway resource created above.
} 

# Routes creation in private route table
resource "aws_route" "private_nat" {                    # resource block to create a route in the private route table for internet access.
  route_table_id         = aws_route_table.private.id   # to specify the route table ID to which the route will be added, we are using the ID of the private route table created above.
  destination_cidr_block = "0.0.0.0/0"                 # to specify the destination CIDR block for the route, we are using "0.0.0.0/0" which represents all IP addresses in the internet. IGW is used as the target for this route to allow internet access for instances in the private subnets.
  nat_gateway_id = aws_nat_gateway.main.id # to specify the target for the route, we are using the ID of the NAT Gateway resource created above.
  depends_on = [aws_nat_gateway.main]               # to ensure that the route is created after the NAT Gateway, we are using the depends_on argument to specify the dependency on the NAT Gateway resource created above.
} 
# Routes creation in database route table
resource "aws_route" "database_nat" {                    # resource block to create a route in the private route table for internet access.
  route_table_id         = aws_route_table.database.id   # to specify the route table ID to which the route will be added, we are using the ID of the database route table created above.
  destination_cidr_block = "0.0.0.0/0"                 # to specify the destination CIDR block for the route, we are using "0.0.0.0/0" which represents all IP addresses in the internet. IGW is used as the target for this route to allow internet access for instances in the private subnets.
  nat_gateway_id = aws_nat_gateway.main.id           # to specify the target for the route, we are using the ID of the NAT Gateway resource created above.
  depends_on = [aws_nat_gateway.main]               # to ensure that the route is created after the NAT Gateway, we are using the depends_on argument to specify the dependency on the NAT Gateway resource created above.
} 

#  # Association of public subnets with public route table  
# resource "aws_route_table_association" "public" {         # resource block to associate public subnets with the public route table.
#   subnet_id = aws_subnet.public[0].id 
#   route_table_id = aws_route_table.public.id             # to specify the route table ID to be associated with the public subnet, we are using the ID of the public route table created above.
# }    
# resource "aws_route_table_association" "public_1" {       # resource block to associate public subnets with the public route table.
#   subnet_id = aws_subnet.public[1].id 
#   route_table_id = aws_route_table.public.id             # to specify the route table ID to be associated with the public subnet, we are using the ID of the public route table created above.
# }                                                   

# not like this we have to use count for this above both association blocks to associate both public subnets with the public route table. we will learn this in next section when we will learn about count and for_each meta-arguments in terraform.
# Association of public subnets with public route table 
resource "aws_route_table_association" "public" {         # resource block to associate public subnets with the public route table.
  count = length(var.public_subnets_cidrs)               # to specify the number of associations to create based on the length of the public_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the public subnets.
  subnet_id = aws_subnet.public[count.index].id           # to specify the subnet ID to be associated with the public route table, we are using the IDs of the public subnets created above and we are accessing each subnet ID using the count.index.
  route_table_id = aws_route_table.public.id              # to specify the route table ID to be associated with the public subnet, we are using the ID of the public route table created above.
}

# Association of private subnets with private route table
resource "aws_route_table_association" "private" {         # resource block to associate private subnets with the private route table.
  count = length(var.private_subnets_cidrs)               # to specify the number of associations to create based on the length of the private_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the private subnets.
  subnet_id = aws_subnet.private[count.index].id           # to specify the subnet ID to be associated with the private route table, we are using the IDs of the private subnets created above and we are accessing each subnet ID using the count.index.
  route_table_id = aws_route_table.private.id              # to specify the route table ID to be associated with the private subnet, we are using the ID of the private route table created above.
}

# Association of database subnets with database route table
resource "aws_route_table_association" "database" {         # resource block to associate database          subnets with the database route table.
  count = length(var.database_subnets_cidrs)               # to specify the number of associations to create based on the length of the database_subnets_cidrs variable which is defined in variables.tf file as a list of CIDR blocks for the database subnets.
  subnet_id = aws_subnet.database[count.index].id           # to specify the subnet ID to be associated with the database route table, we are using the IDs of the database subnets created above and we are accessing each subnet ID using the count.index.
  route_table_id = aws_route_table.database.id              # to specify the route table ID to be associated with the database subnet, we are using the ID of the database route table created above.
}