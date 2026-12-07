################################################################################
# hub-sg-vpc
################################################################################

hub-sg-vpc-name                 = "hub-sg-vpc"
hub-sg-vpc-cidr                 = "10.0.0.0/16"
hub-sg-vpc-azs                  = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]
hub-sg-vpc-private_subnets      = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
hub-sg-vpc-private_subnet_names = ["hub-sg-private-subnet-1a", "hub-sg-private-subnet-1b", "hub-sg-private-subnet-1c"]

################################################################################
# spoke1-sg-vpc
################################################################################

spoke1-sg-vpc-name                 = "spoke1-sg-vpc"
spoke1-sg-vpc-cidr                 = "10.10.0.0/16"
spoke1-sg-vpc-azs                  = ["ap-southeast-1a", /* "ap-southeast-1b", "ap-southeast-1c" */]
spoke1-sg-vpc-private_subnets      = ["10.10.1.0/24" /*, "10.0.2.0/24", "10.0.3.0/24" */]
spoke1-sg-vpc-private_subnet_names = ["spoke1-sg-private-subnet-1a"]

################################################################################
# spoke2-sg-vpc
################################################################################

spoke2-sg-vpc-name                 = "spoke2-sg-vpc"
spoke2-sg-vpc-cidr                 = "10.20.0.0/16"
spoke2-sg-vpc-azs                  = ["ap-southeast-1a", /* "ap-southeast-1b", "ap-southeast-1c" */]
spoke2-sg-vpc-private_subnets      = ["10.20.1.0/24" /*, "10.0.2.0/24", "10.0.3.0/24" */]
spoke2-sg-vpc-private_subnet_names = ["spoke2-sg-private-subnet-1a"]