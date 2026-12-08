output "hub-endpoints-sg-id" {
  description = "Security Group ID of hub-endpoints"
  value       = module.hub-endpoints-sg.id
}
output "interface-endpoint-ids" {
  description = "Interface Endpoints IDs of hub VPC"
  value = {
    ssm         = aws_vpc_endpoint.ssm.id
    ssmmessages = aws_vpc_endpoint.ssmmessages.id
    ec2messages = aws_vpc_endpoint.ec2messages.id
    s3          = aws_vpc_endpoint.s3.id
  }
}
output "ssm-dns-entry" {
  description = "DNS entry of ssm"
  value       = aws_vpc_endpoint.ssm.dns_entry
}
output "ssmmessage-dns-entry" {
  description = "DNS entry of ssmmessages"
  value       = aws_vpc_endpoint.ssmmessages.dns_entry
}
output "ec2message-dns-entry" {
  description = "DNS entry of ec2messages"
  value       = aws_vpc_endpoint.ec2messages.dns_entry
}
output "private-hosted-zone-ids" {
  description = "IDs for four private hosted zones"
  value = {
    ssm         = module.ssm-private-zone.id
    ssmmessages = module.ssmmessages-private-zone.id
    ec2messages = module.ec2messages-private-zone.id
    s3          = module.s3-private-zone.id
  }
}

