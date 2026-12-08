################################################################################
# hub-sg-vpc
################################################################################
output "hub-sg-vpc-id" {
  description = "VPC ID of hub-sg-vpc"
  value       = module.hub-sg-vpc.vpc_id
}
output "hub-sg-vpc-cidr_block" {
  description = "CIDR of hub-sg-vpc"
  value       = module.hub-sg-vpc.vpc_cidr_block
}
output "hub-sg-vpc-private-subnets" {
  description = "Private Subnets of hub-sg-vpc"
  value       = module.hub-sg-vpc.private_subnets
}
output "hub-sg-vpc-private-rtb" {
  description = "Route Table ID of hub-sg-vpc"
  value       = module.hub-sg-vpc.private_route_table_ids
}
################################################################################
# spoke1-sg-vpc
################################################################################
output "spoke1-sg-vpc-id" {
  description = "VPC ID of spoke1-sg-vpc"
  value       = module.spoke1-sg-vpc.vpc_id
}
output "spoke1-sg-vpc-cidr_block" {
  description = "CIDR of spoke1-sg-vpc"
  value       = module.spoke1-sg-vpc.vpc_cidr_block
}
output "spoke1-sg-vpc-private-subnets" {
  description = "Private Subnets of spoke1-sg-vpc"
  value       = module.spoke1-sg-vpc.private_subnets
}
output "spoke1-sg-vpc-private-rtb" {
  description = "Route Table ID of spoke1-sg-vpc"
  value       = module.spoke1-sg-vpc.private_route_table_ids
}
################################################################################
# spoke2-sg-vpc
################################################################################
output "spoke2-sg-vpc-id" {
  description = "VPC ID of spoke2-sg-vpc"
  value       = module.spoke2-sg-vpc.vpc_id
}
output "spoke2-sg-vpc-cidr_block" {
  description = "CIDR of spoke2-sg-vpc"
  value       = module.spoke2-sg-vpc.vpc_cidr_block
}
output "spoke2-sg-private-subnets" {
  description = "Private Subnets of spoke2-sg-vpc"
  value       = module.spoke2-sg-vpc.private_subnets
}
output "spoke2-sg-vpc-private-rtb" {
  description = "Route Table ID of spoke2-sg-vpc"
  value       = module.spoke2-sg-vpc.private_route_table_ids
}

output "regions" {
  description = "Regions of VPC"
  value = {
    hub   = var.region1
    spoke = var.region2
  }
}