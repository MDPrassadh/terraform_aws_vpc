# Terraform AWS VPC Module Customised
<img width="1082" height="532" alt="image" src="https://github.com/user-attachments/assets/e492bd6f-2ab4-4d24-be20-5f2832f69abe" />




This module is going to create the following resources. for HA we are going to get first 2 AZ.

* VPC
* Internet Gateway associated with VPC
* 2 Public Subnets [us-east-1a, us-east-1b]
* 2 Private Subnets [us-east-1a, us-east-1b]
* 2 Database Subnets [us-east-1a, us-east-1b]
* Database subnet group
* EIP
* NAT Gateway
* Public Route table
* Private Route table
* Database Route table
* Routes
* Route table associations with subnets
* Peering with default VPC(if Required) if not required default no if not default peering created
* Peering routes in acceptor and requestor route tables

# Inputs
* project_name (Mandatory): User must supply their project name.
* environment (Mandatory): User must supply their environment name.
* vpc_cidr (Mandatory): User must supply their VPC CIDR.
* enable_dns_hostnames (Optional): defaults to true.
* common_tags (Optional): Default is empty. User can supply tags in map(string) format.
* vpc_tags (Optional): Default is empty. User can supply tags in map(string) format.
* igw_tags (Optional): Default is empty. User can supply tags in map(string) format.
* public_subnet_cidrs (Mandatory): User must supply only 2 valid public subnet CIDR.
* public_subnet_tags (Optional): Default is empty. User can supply tags in map(string) format.
* private_subnet_cidrs (Mandatory): User must supply only 2 valid private subnet CIDR.
* private_subnet_tags (Optional): Default is empty. User can supply tags in map(string) format.
* database_subnet_cidrs (Mandatory): User must supply only 2 valid database subnet CIDR.
* database_subnet_tags (Optional): Default is empty. User can supply tags in map(string) format.
* db_subnet_group_tags (Optional): Default is empty. User can supply tags in map(string) format.
* nat_gateway_tags (Optional): Default is empty. User can supply tags in map(string) format.
* public_route_table_tags (Optional): Default is empty. User can supply tags in map(string) format.
* private_route_table_tags (Optional): Default is empty. User can supply tags in map(string) format.
* database_route_table_tags (Optional): Default is empty. User can supply tags in map(string) format.
* is_peering_required (Optional): defaults to false
* vpc_peering_tags (Optional): Default is empty. User can supply tags in map(string) format.

# Outputs
* vpc_id: VPC ID created
* public_subnet_ids: list of 2 public subnet ids created [us-east-1a, us-east-1b]
* private_subnet_ids: list of 2 private subnet ids created [us-east-1a, us-east-1b]
* database_subnet_ids: list of 2 database subnet ids created [us-east-1a, us-east-1b]
