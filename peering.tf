resource "aws_vpc_peering_connection" "peering" {
  count = var.is_peering_required ? 1 : 0
  vpc_id        = aws_vpc.main.id
  peer_vpc_id   = data.aws_vpc.default.id # Acceptor Assuming you want to peer with the default VPC in the region. You can change this to peer with another VPC by providing its ID as a variable.
  #peer_region   = var.peer_region        # Optional: Specify the region of the peer VPC if it's in a different region (for inter-region peering)
  auto_accept   = var.auto_accept

  tags = merge (
    var.common_tags,
    var.vpc_peering_tags,
    {
      Name = "${local.resource_name}-default"
    }
  )
}

resource "aws_route" "public_peering" {  # route resource to create a route in the public route table to route traffic destined for the peer VPC through the VPC peering connection.
  count = var.is_peering_required ? 1 : 0    # to conditionally create this route only if peering is required.   
  route_table_id         = aws_route_table.public.id    # to specify the ID of the public route table where this route will be added.
  destination_cidr_block = data.aws_vpc.default.cidr_block   # to specify the CIDR block of the peer VPC (in this case, the default VPC) as the destination for this route.
  vpc_peering_connection_id = aws_vpc_peering_connection.peering[0].id  # to specify the ID of the VPC peering connection that will be used for this route.            
  #vpc_peering_connection_id = aws_vpc_peering_connection.peering[count.index].id  # to specify the ID of the VPC peering connection that will be used for this route.
  depends_on = [aws_vpc_peering_connection.peering]  # to ensure that this route is created only after the VPC peering connection has been established.}   
}

resource "aws_route" "private_peering" {  # route resource to create a route in the public route table to route traffic destined for the peer VPC through the VPC peering connection.
  count = var.is_peering_required ? 1 : 0    # to conditionally create this route only if peering is required.   
  route_table_id         = aws_route_table.private.id    # to specify the ID of the private route table where this route will be added.
  destination_cidr_block = data.aws_vpc.default.cidr_block   # to specify the CIDR block of the peer VPC (in this case, the default VPC) as the destination for this route.
  vpc_peering_connection_id = aws_vpc_peering_connection.peering[0].id  # to specify the ID of the VPC peering connection that will be used for this route.            
  #vpc_peering_connection_id = aws_vpc_peering_connection.peering[count.index].id  # to specify the ID of the VPC peering connection that will be used for this route.
  depends_on = [aws_vpc_peering_connection.peering]  # to ensure that this route is created only after the VPC peering connection has been established.}   
}

resource "aws_route" "database_peering" {  # route resource to create a route in the public route table to route traffic destined for the peer VPC through the VPC peering connection.
  count = var.is_peering_required ? 1 : 0    # to conditionally create this route only if peering is required.   
  route_table_id         = aws_route_table.database.id    # to specify the ID of the database route table where this route will be added.
  destination_cidr_block = data.aws_vpc.default.cidr_block   # to specify the CIDR block of the peer VPC (in this case, the default VPC) as the destination for this route.
  vpc_peering_connection_id = aws_vpc_peering_connection.peering[0].id  # to specify the ID of the VPC peering connection that will be used for this route.            
  #vpc_peering_connection_id = aws_vpc_peering_connection.peering[count.index].id  # to specify the ID of the VPC peering connection that will be used for this route.
  depends_on = [aws_vpc_peering_connection.peering]  # to ensure that this route is created only after the VPC peering connection has been established.}   
}
  

resource "aws_route" "default_peering" {  # route resource to create a route in the main route table of the default VPC to route traffic destined for our VPC through the VPC peering connection. This allows resources in the default VPC to communicate with resources in our VPC through the peering connection.
  count = var.is_peering_required ? 1 : 0  # to conditionally create this route only if peering is required.
  route_table_id            = data.aws_route_table.main.route_table_id # to specify the ID of the main route table of the default VPC where this route will be added.
  destination_cidr_block    = var.vpc_cidr  # to specify the CIDR block of our VPC as the destination for this route, allowing traffic destined for our VPC to be routed through the peering connection.
  vpc_peering_connection_id = aws_vpc_peering_connection.peering[count.index].id # to specify the ID of the VPC peering connection that will be used for this route. We are using count.index here to reference the correct peering connection in case there are multiple connections (though in this case, we expect only one).
}

