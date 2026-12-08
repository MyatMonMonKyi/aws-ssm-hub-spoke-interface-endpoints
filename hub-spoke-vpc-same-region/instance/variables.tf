variable "spoke-prefix" {
  description = "Prefix of spoke1-sg-vpc & spoke2-sg-vpc"
  type        = string
  default     = "spoke"
}
variable "spoke1-prefix" {
  description = "Prefix of spoke1 ec2"
  type        = string
  default     = "spoke1-ec2"
}
variable "spoke2-prefix" {
  description = "Prefix of spoke2 ec2"
  type        = string
  default     = "spoke2-ec2"
}