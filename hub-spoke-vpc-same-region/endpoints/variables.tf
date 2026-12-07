variable "hub_prefix" {
    description = "Prefix of hub-sg-vpc"
    type        = string
    default     = "hub"
}
variable "region" {
    description = "Region of hub and spoke vpcs"
    type        = string
    default     = "ap-southeast-1"
}