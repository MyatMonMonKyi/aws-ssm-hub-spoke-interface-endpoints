################################################################################
# Remote state: ../vpc
################################################################################

data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../vpc/terraform.tfstate"
  }
}

################################################################################
# hub-sg-vpc to spoke1-sg-vpc | VPC peering
################################################################################
# 1. Requester's side of the connection (creates the request)
resource "aws_vpc_peering_connection" "hub-to-spoke1" {
  vpc_id      = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-id
  auto_accept = false
  peer_region = "ap-southeast-1"

  tags = {
    Side = "Requester"
  }
}

# 2. Accepter's side of the connection (accepts the request in Tokyo)
resource "aws_vpc_peering_connection_accepter" "hub-to-spoke1" {
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke1.id
  auto_accept               = true

  tags = {
    Side = "Accepter"
  }
}
# # 3. Enable DNS resolution on the Requester side (runs AFTER acceptance)
# resource "aws_vpc_peering_connection_options" "requester" {
#   vpc_peering_connection_id = aws_vpc_peering_connection_accepter.hub-to-spoke1.id

#   requester {
#     allow_remote_vpc_dns_resolution = true
#   }
# }

# # 4. Enable DNS resolution on the Accepter side (runs AFTER acceptance)
# resource "aws_vpc_peering_connection_options" "accepter" {
#   vpc_peering_connection_id = aws_vpc_peering_connection_accepter.hub-to-spoke1.id

#   accepter {
#     allow_remote_vpc_dns_resolution = true
#   }
# }

resource "aws_route" "hub-to-spoke1" {
  count                     = length(data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-rtb)
  route_table_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-rtb[count.index]
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke1.id
}
resource "aws_route" "spoke1-to-hub" {
  count                     = length(data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-private-rtb)
  route_table_id            = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-private-rtb[count.index]
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke1.id
}

################################################################################
# hub-sg-vpc to spoke2-sg-vpc | VPC peering
################################################################################
# 1. Requester's side of the connection (creates the request)
resource "aws_vpc_peering_connection" "hub-to-spoke2" {
  vpc_id      = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  peer_vpc_id = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-id
  auto_accept = false
  peer_region = "ap-southeast-1"

  tags = {
    Side = "Requester"
  }
}

# 2. Accepter's side of the connection (accepts the request in Tokyo)
resource "aws_vpc_peering_connection_accepter" "hub-to-spoke2" {
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke2.id
  auto_accept               = true

  tags = {
    Side = "Accepter"
  }
}
# # 3. Enable DNS resolution on the Requester side (runs AFTER acceptance)
# resource "aws_vpc_peering_connection_options" "requester" {
#   vpc_peering_connection_id = aws_vpc_peering_connection_accepter.hub-to-spoke2.id

#   requester {
#     allow_remote_vpc_dns_resolution = true
#   }
# }

# # 4. Enable DNS resolution on the Accepter side (runs AFTER acceptance)
# resource "aws_vpc_peering_connection_options" "accepter" {
#   vpc_peering_connection_id = aws_vpc_peering_connection_accepter.hub-to-spoke2.id

#   accepter {
#     allow_remote_vpc_dns_resolution = true
#   }
# }

resource "aws_route" "hub-to-spoke2" {
  count                     = length(data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-rtb)
  route_table_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-rtb[count.index]
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke2.id
}
resource "aws_route" "spoke2-to-hub" {
  count                     = length(data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-private-rtb)
  route_table_id            = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-private-rtb[count.index]
  destination_cidr_block    = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.hub-to-spoke2.id
}