data "aws_availability_zones" "available" { # data block to get availability zones information from AWS.
  state = "available"
}
data "aws_vpc" "default" {
  default = true
}

data "aws_route_table" "main" {
  vpc_id = data.aws_vpc.default.id
  filter {
    name   = "association.main"
    values = ["true"]
  }
}
