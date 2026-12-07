################################################################################
# hub-sg-vpc
################################################################################

module "hub-sg-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3" # pin to exact version - HashiCorp Recommendation
  #   version = "~> 6.7.1" # >= 6.7.1, < 6.8.0 - accept patch releases within the same minior
  #   version = "~> 6.7" # >= 6.7.0, < 7.0.0 - accept minor and patch releases within the major version
  #   version = ">= 6.7.1" # Any later version, including new majors

  name = var.hub-sg-vpc-name
  cidr = var.hub-sg-vpc-cidr
  azs  = var.hub-sg-vpc-azs

  private_subnets      = var.hub-sg-vpc-private_subnets
  private_subnet_names = var.hub-sg-vpc-private_subnet_names
  enable_nat_gateway   = false
  # single_nat_gateway   = true //Create only 1 private table
}

################################################################################
# spoke1-sg-vpc
################################################################################

module "spoke1-sg-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3"


  name = var.spoke1-sg-vpc-name
  cidr = var.spoke1-sg-vpc-cidr
  azs  = var.spoke1-sg-vpc-azs

  private_subnets    = var.spoke1-sg-vpc-private_subnets
  enable_nat_gateway = false
  single_nat_gateway = true //Create only 1 private table

}

################################################################################
# spoke2-sg-vpc
################################################################################

module "spoke2-sg-vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3"


  name = var.spoke2-sg-vpc-name
  cidr = var.spoke2-sg-vpc-cidr
  azs  = var.spoke2-sg-vpc-azs

  private_subnets    = var.spoke2-sg-vpc-private_subnets
  enable_nat_gateway = false
  single_nat_gateway = true //Create only 1 private table

}