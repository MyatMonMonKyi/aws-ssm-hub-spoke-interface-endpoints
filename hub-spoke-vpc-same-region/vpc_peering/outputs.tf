output "hub-to-spoke1-peering-id" {
    description = "VPC Peering Connection ID"
    value       = aws_vpc_peering_connection.hub-to-spoke1.id
}
output "hub-to-spoke2-peering-id" {
    description = "VPC Peering Connection ID"
    value       = aws_vpc_peering_connection.hub-to-spoke2.id
}