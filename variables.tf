variable "project_name" {
  description = "The name of the project"
  type        = string
}
variable "environment" {
  description = "The environment name (e.g., dev, staging, prod)"
  type        = string
}
variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  #default     = "10.0.0.0/16"
}
variable "enable_dns_hostnames" {
  description = "Whether to enable DNS support in the VPC"
  type        = bool
  default     = true
}
variable "igw_tags" {
  description = "A map of tags to apply to the Internet Gateway resource"
  type        = map(string)
  default     = {}
}
variable "public_subnets_tags" {
  description = "A map of tags to apply to the public subnets resource"
  type        = map(string)
  default     = {}
}
variable "private_subnets_tags" {
  description = "A map of tags to apply to the private subnets resource"
  type        = map(string)
  default     = {}
}
variable "database_subnets_tags" {
  description = "A map of tags to apply to the database subnets resource"
  type        = map(string)
  default     = {}
}
# Optional 
variable "common_tags" {
  description = "A map of tags to apply to all resources"
  type        = map(string)
  default     = {}
}
# Optional 
variable "vpc_tags" {
  description = "A map of tags to apply to the VPC resource"
  type        = map(string)
  default     = {}
}

variable "public_subnets_cidrs" {
  description = "A list of CIDR blocks for the public subnets"
  type        = list(string)
  validation {
    condition     = length(var.public_subnets_cidrs) == 2
    error_message = "Exactly 2 CIDR blocks must be provided for public subnet CIDRs."
  }
}

variable "private_subnets_cidrs" {
  description = "A list of CIDR blocks for the private subnets"
  type        = list(string)
  validation {
    condition     = length(var.private_subnets_cidrs) == 2
    error_message = "Exactly 2 CIDR blocks must be provided for private subnet CIDRs."
  }
}

variable "database_subnets_cidrs" {
  description = "A list of CIDR blocks for the database subnets"
  type        = list(string)
  validation {
    condition     = length(var.database_subnets_cidrs) == 2
    error_message = "Exactly 2 CIDR blocks must be provided for database subnet CIDRs."
  }
}

variable "db_subnet_group_tags" {
  description = "A map of tags to apply to the DB Subnet Group resource"
  type        = map(string)
  default     = {}
}

variable "nat_gateway_tags" {
  description = "A map of tags to apply to the NAT Gateway resource"
  type        = map(string)
  default     = {}
}
variable "nat_eip_tags" {
  description = "A map of tags to apply to the NAT Gateway Elastic IP resource"
  type        = map(string)
  default     = {}
}
variable "public_route_table_tags" {
  description = "A map of tags to apply to the public Route Table resource"
  type        = map(string)
  default     = {}
}

variable "private_route_table_tags" {
  description = "A map of tags to apply to the private Route Table resource"
  type        = map(string)
  default     = {}
}
variable "database_route_table_tags" {
  description = "A map of tags to apply to the database Route Table resource"
  type        = map(string)
  default     = {}
}
variable "is_peering_required" {
  description = "Whether to create a VPC peering connection"
  type        = bool
  default     = false
}
variable "auto_accept" {
  description = "Whether to auto-accept the VPC peering connection (if peering is required)"
  type        = bool
  default     = true
}
variable "vpc_peering_tags" {
  description = "A map of tags to apply to the VPC peering connection resource"
  type        = map(string)
  default     = {}
}
