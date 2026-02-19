output "vpc_id" { # output block to get vpc_id as output from module.
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "The IDs of the public subnets"
  value       = aws_subnet.public[*].id
}
output "private_subnet_ids" {
  description = "The IDs of the private subnets"
  value       = aws_subnet.private[*].id
}
output "database_subnet_ids" {
  description = "The IDs of the database subnets"
  value       = aws_subnet.database[*].id
}


# output "az_info" { # output block to get availability zones information as output from module.
#   description = "The availability zones available in the region"
#   value       = data.aws_availability_zones.available.names
# }
# output "default_vpc_info" {
#   description = "The ID of the default VPC in the region"
#   value       = data.aws_vpc.default
# }
# output "main_route_table_info" {
#   description = "The ID of the main route table associated with the default VPC"
#   value       = data.aws_route_table.main
# }