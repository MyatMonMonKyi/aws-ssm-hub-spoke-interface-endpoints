output "session_manager_role_arn" {
  description = "ARN of the Session Manager IAM role"
  value       = aws_iam_role.session_manager_role.arn
}

output "instance_profile_id" {
  description = "Instance Profile ID"
  value       = aws_iam_instance_profile.session_manager_profile.id
}

output "instance_ids" {
  description = "Instance IDs"
  value = {
    instance01 = module.spoke1-ec2.id
    instance02 = module.spoke2-ec2.id
  }
}

output "session_manager_commands" {
  description = "AWS CLI commands to connect to instances via Session Manager"
  # Install SessionManager Plugin
  # https://docs.aws.amazon.com/systems-manager/latest/userguide/install-plugin-macos-overview.html
  value = {
    instance01 = "aws ssm start-session --target ${module.spoke1-ec2.id}"
    instance02 = "aws ssm start-session --target ${module.spoke2-ec2.id}"
  }
}