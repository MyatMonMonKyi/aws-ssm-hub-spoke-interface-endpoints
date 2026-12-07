################################################################################
# Shared
################################################################################
variable "region1" {
  description = "AWS region for the hub VPC"
  type        = string
  default     = "ap-southeast-1"
}
variable "region2" {
  description = "AWS region for the hub VPC"
  type        = string
  default     = "ap-northeast-1"
}

################################################################################
# hub-vpc
################################################################################
variable "hub-sg-vpc-name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "hub-sg-vpc-cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.0.0.0/16"
}

variable "hub-sg-vpc-azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "hub-sg-vpc-private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "hub-sg-vpc-private_subnet_names" {
  description = "Explicit values to use in the Name tag on Hub private subnets. If empty, Name tags are generated"
  type        = list(string)
  default     = []
}

################################################################################
# spoke1-sg-vpc
################################################################################
variable "spoke1-sg-vpc-name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "spoke1-sg-vpc-cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.10.0.0/16"
}

variable "spoke1-sg-vpc-azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "spoke1-sg-vpc-private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "spoke1-sg-vpc-private_subnet_names" {
  description = "Explicit values to use in the Name tag on Spoke1 private subnets. If empty, Name tags are generated"
  type        = list(string)
  default     = []
}

################################################################################
# spoke2-sg-vpc
################################################################################
variable "spoke2-sg-vpc-name" {
  description = "Name to be used on all the resources as identifier"
  type        = string
  default     = ""
}

variable "spoke2-sg-vpc-cidr" {
  description = "(Optional) The IPv4 CIDR block for the VPC. CIDR can be explicitly set or it can be derived from IPAM using `ipv4_netmask_length` & `ipv4_ipam_pool_id`"
  type        = string
  default     = "10.20.0.0/16"
}

variable "spoke2-sg-vpc-azs" {
  description = "A list of availability zones names or ids in the region"
  type        = list(string)
  default     = []
}

variable "spoke2-sg-vpc-private_subnets" {
  description = "A list of private subnets inside the VPC"
  type        = list(string)
  default     = []
}

variable "spoke2-sg-vpc-private_subnet_names" {
  description = "Explicit values to use in the Name tag on spoke2 private subnets. If empty, Name tags are generated"
  type        = list(string)
  default     = []
}