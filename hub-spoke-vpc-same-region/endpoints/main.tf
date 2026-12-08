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
# Interface Endpoints 
#############################################################
module "hub-endpoints-sg" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name          = "${var.hub-prefix}-endpoint-sg"
  description   = "${var.hub-prefix}-endpoint-sg"
  vpc_id        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  ingress_rules = local.hub-endpoints-ingress_rules
  # egress_rules  = var.profile_sg_egress_rules
  tags = {
    Name = "${var.hub-prefix}-endpoint-sg"
  }
}


# VPC Endpoint for SSM
resource "aws_vpc_endpoint" "ssm" {
  # count               = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets
  vpc_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  service_name      = "com.amazonaws.${var.region}.ssm"
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets

  security_group_ids  = [module.hub-endpoints-sg.id]
  private_dns_enabled = false //true with no need PHZ

  tags = {
    Name = "${var.hub-prefix}-ssm-endpoint"
  }
}
# VPC Endpoint for SSM-Messages
resource "aws_vpc_endpoint" "ssmmessages" {
  # count               = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets
  vpc_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  service_name      = "com.amazonaws.${var.region}.ssmmessages"
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets

  security_group_ids  = [module.hub-endpoints-sg.id]
  private_dns_enabled = false //true with no need PHZ

  tags = {
    Name = "${var.hub-prefix}-ssmmessages-endpoint"
  }
}
# VPC Endpoint for EC2-Messages
resource "aws_vpc_endpoint" "ec2messages" {
  # count               = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets
  vpc_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  service_name      = "com.amazonaws.${var.region}.ec2messages"
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets

  security_group_ids  = [module.hub-endpoints-sg.id]
  private_dns_enabled = false //true with no need PHZ

  tags = {
    Name = "${var.hub-prefix}-ec2messages-endpoint"
  }
}
# VPC Endpoint for S3
resource "aws_vpc_endpoint" "s3" {
  # count               = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets
  vpc_id            = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
  service_name      = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Interface"
  subnet_ids        = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-private-subnets

  security_group_ids  = [module.hub-endpoints-sg.id]
  private_dns_enabled = false //true with gateway endpoint type

  tags = {
    Name = "${var.hub-prefix}-s3-endpoint"
  }
}

################################################################################
# route53_private_zone
################################################################################

module "ssm-private-zone" {
  source  = "terraform-aws-modules/route53/aws"
  version = "6.5.1"

  name                           = "ssm.${var.region}.amazonaws.com"
  vpc                            = local.route53_vpcs   //To create private hosted zone
  # vpc_association_authorizations = local.vpc_association_authorizations
  records                        = {
    ssm_vpce    =     local.route53_private_zone_records.ssm_vpce
  }
}

module "ssmmessages-private-zone" {
  source  = "terraform-aws-modules/route53/aws"
  version = "6.5.1"

  name                           = "ssmmessages.${var.region}.amazonaws.com"
  vpc                            = local.route53_vpcs       //To create private hosted zone
  # vpc_association_authorizations = local.vpc_association_authorizations
  records                        = {
    ssmmessages_vpce             =local.route53_private_zone_records.ssmmessages_vpce
  }
}

module "ec2messages-private-zone" {
  source  = "terraform-aws-modules/route53/aws"
  version = "6.5.1"

  name                           = "ec2messages.${var.region}.amazonaws.com"
  vpc                            = local.route53_vpcs     //To create private hosted zone
  # vpc_association_authorizations = local.vpc_association_authorizations
  records                        = {
    ec2messages_vpce    =   local.route53_private_zone_records.ec2messages_vpce
  }
}

module "s3-private-zone" {
  source  = "terraform-aws-modules/route53/aws"
  version = "6.5.1"

  name                           = "s3.${var.region}.amazonaws.com"
  vpc                            = local.route53_vpcs       //To create private hosted zone
  # vpc_association_authorizations = local.vpc_association_authorizations
  records                        = {
    s3_vpce   =   local.route53_private_zone_records.s3_vpce
  }
}

