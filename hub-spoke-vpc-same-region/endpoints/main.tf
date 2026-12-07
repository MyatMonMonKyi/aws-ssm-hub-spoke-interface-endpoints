################################################################################
# Remote state: ../vpc
################################################################################

data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../vpc/terraform.tfstate"
  }
}


#############################################################
# VPC Endpoints for Session Manager
#############################################################
module "hub-endpoints-sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name          = "hub-endpoints-sg"
  description   = "hub-endpoints-sg"
  vpc_id        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  ingress_rules = local.profile_sg_ingress_rules
  egress_rules  = var.profile_sg_egress_rules
  tags = {
    Name = "hub-endpoints-sg"
  }
}


# VPC Endpoint for SSM
resource "aws_vpc_endpoint" "ssm" {
  count = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private_subnets
  vpc_id            = aws_vpc.frontend_vpc.id
  service_name      = "com.amazonaws.${var.region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private_subnets[count.index]

  security_group_ids  = [aws_security_group.vpc_endpoint_sg.id]
  private_dns_enabled = true

  tags = {
    Name        = "${var.frontend_prefix}-ssm-endpoint"
    environment = var.frontend_environment
  }
}