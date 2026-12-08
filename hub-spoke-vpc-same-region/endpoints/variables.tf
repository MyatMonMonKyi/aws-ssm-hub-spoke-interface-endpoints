variable "hub-prefix" {
  description = "Prefix of hub-sg-vpc"
  type        = string
  default     = "hub"
}
variable "region" {
  description = "Region of hub and spoke vpcs"
  type        = string
  default     = "ap-southeast-1"
}

################################################################################
# endpoints-security-group
################################################################################
variable "hub-endpoints-static-ingress_rules" {
  description = "Static ingress rules for hub-endpoints"
  default     = {}
}
locals {
  hub-endpoints-ingress_rules = merge(
    var.hub-endpoints-static-ingress_rules,
    {
      from_spoke1 = {
        cidr_ipv4   = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-cidr_block
        from_port   = 443
        to_port     = 443
        ip_protocol = "tcp"
        description = "HTTPS from spoke1"
      }
      from_spoke2 = {
        cidr_ipv4   = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-cidr_block
        from_port   = 443
        to_port     = 443
        ip_protocol = "tcp"
        description = "HTTPS from spoke2"
      }
    }
  )
}
################################################################################
# route53-private-zone
################################################################################
locals {
  route53_vpcs = {
    hub_vpc = {
      vpc_id = data.terraform_remote_state.vpc.outputs.hub-sg-vpc-id
    }
    spoke1_vpc = {
      vpc_id = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-id
    }
    spoke2_vpc = {
      vpc_id = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-id
    }
  }
}

# variable "hub-vpc_association_authorizations" {
#   description = "A map of VPC association authorizations to create for the Route53 zone"
#   type = map(object({
#     vpc_id     = string
#     vpc_region = optional(string)
#   }))
#   default = null
# }
# locals {
#   vpc_association_authorizations = {
#     spoke1 = {
#       vpc_id     = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-id
#       vpc_region = var.region
#     }
#     spoke2 = {
#       vpc_id     = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-id
#       vpc_region = var.region
#     }
#   }
# }

locals {
  route53_private_zone_records = {
    ssm_vpce = {
      name        = "ssm"
      full_name                = "ssm.${var.region}.amazonaws.com"
      type = "A"
      alias = {
        name                   = aws_vpc_endpoint.ssm.dns_entry[0].dns_name
        zone_id                = aws_vpc_endpoint.ssm.dns_entry[0].hosted_zone_id
        evaluate_target_health = false
      }
    },
    ssmmessages_vpce = {
      name          = "ssmmessages"
      full_name                = "ssmmessages.${var.region}.amazonaws.com"
      type = "A"
      alias = {
        name                   = aws_vpc_endpoint.ssmmessages.dns_entry[0].dns_name
        zone_id                = aws_vpc_endpoint.ssmmessages.dns_entry[0].hosted_zone_id
        evaluate_target_health = false
      }
    },
    ec2messages_vpce = {
      name                     = "ec2messages"
      full_name                = "ec2messages.${var.region}.amazonaws.com"
      type = "A"
      alias = {
        name                   = aws_vpc_endpoint.ec2messages.dns_entry[0].dns_name
        zone_id                = aws_vpc_endpoint.ec2messages.dns_entry[0].hosted_zone_id
        evaluate_target_health = false
      }
    },
    s3_vpce = {
      name                           = "s3"
      full_name                           = "s3.${var.region}.amazonaws.com"

      type = "A"
      alias = {
        name                   = aws_vpc_endpoint.s3.dns_entry[0].dns_name
        zone_id                = aws_vpc_endpoint.s3.dns_entry[0].hosted_zone_id
        evaluate_target_health = false
      }
    }
  }
}