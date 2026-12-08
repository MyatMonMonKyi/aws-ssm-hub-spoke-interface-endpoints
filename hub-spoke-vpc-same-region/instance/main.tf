################################################################################
# Remote state: ../vpc ../endpoints
################################################################################

data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../vpc/terraform.tfstate"
  }
}

data "terraform_remote_state" "endpoints" {
  backend = "local"

  config = {
    path = "../endpoints/terraform.tfstate"
  }
}

#############################################################
# IAM Role for Session Manager
#############################################################

# IAM Role for EC2 instances to access Session Manager
resource "aws_iam_role" "session_manager_role" {
  name = "${var.spoke-prefix}-session-manager-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name = "${var.spoke-prefix}-session-manager-role"
  }
}

# Attach AWS managed policy for Session Manager
resource "aws_iam_role_policy_attachment" "session_manager_policy" {
  role       = aws_iam_role.session_manager_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Instance profile for EC2 instances
resource "aws_iam_instance_profile" "session_manager_profile" {
  name = "${var.spoke-prefix}-session-manager-profile"
  role = aws_iam_role.session_manager_role.name

  tags = {
    Name = "${var.spoke-prefix}-session-manager-profile"
  }
}
#############################################################
# Security Group for Session Manager
#############################################################

resource "aws_security_group" "spoke1_session_manager_sg" {
  name        = "${var.spoke-prefix}-1-session-manager-sg"
  description = "Security group for Session Manager access"
  vpc_id      = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-id

  # # Outbound rules for Session Manager
  # egress {
  #   from_port = 443
  #   to_port   = 443
  #   protocol  = "tcp"
  #   # it works, but it is less secure: it gives the EC2 instance the ability to reach any IP on the internet, not just AWS SSM endpoints.
  #   # The recommended practice is least privilege: restrict outbound traffic to only the necessary destination IPs or endpoint security group for SSM connectivity.
  #   # cidr_blocks = ["0.0.0.0/0"]
  #   security_groups = [aws_security_group.vpc_endpoint_sg.id]
  #   description     = "HTTPS outbound for Session Manager"
  # }

  #   egress {
  #     from_port   = 80
  #     to_port     = 80
  #     protocol    = "tcp"
  #     cidr_blocks = ["0.0.0.0/0"]
  #     description = "HTTP outbound for package updates"
  #   }

  #   egress {
  #     from_port   = 443
  #     to_port     = 443
  #     protocol    = "tcp"
  #     cidr_blocks = ["0.0.0.0/0"]
  #     description = "HTTPS outbound for package updates"
  #   }

  tags = {
    Name = "${var.spoke-prefix}-1-session-manager-sg"
  }
}

# Egress rule for HTTPS traffic to VPC endpoints (Session Manager)
resource "aws_vpc_security_group_egress_rule" "spoke1_session_manager_https_egress" {
  security_group_id = aws_security_group.spoke1_session_manager_sg.id
  # The recommended practice is least privilege: restrict outbound traffic to only the necessary destination IPs or endpoint security group for SSM connectivity.
  referenced_security_group_id = data.terraform_remote_state.endpoints.outputs.hub-endpoints-sg-id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
  description                  = "HTTPS outbound for Session Manager to VPC endpoints"

  tags = {
    Name = "${var.spoke-prefix}-1-session-manager-https-egress"
  }
}

resource "aws_security_group" "spoke2_session_manager_sg" {
  name        = "${var.spoke-prefix}-2-session-manager-sg"
  description = "Security group for Session Manager access"
  vpc_id      = data.terraform_remote_state.vpc.outputs.spoke2-sg-vpc-id

  # # Outbound rules for Session Manager
  # egress {
  #   from_port = 443
  #   to_port   = 443
  #   protocol  = "tcp"
  #   # it works, but it is less secure: it gives the EC2 instance the ability to reach any IP on the internet, not just AWS SSM endpoints.
  #   # The recommended practice is least privilege: restrict outbound traffic to only the necessary destination IPs or endpoint security group for SSM connectivity.
  #   # cidr_blocks = ["0.0.0.0/0"]
  #   security_groups = [aws_security_group.vpc_endpoint_sg.id]
  #   description     = "HTTPS outbound for Session Manager"
  # }

  #   egress {
  #     from_port   = 80
  #     to_port     = 80
  #     protocol    = "tcp"
  #     cidr_blocks = ["0.0.0.0/0"]
  #     description = "HTTP outbound for package updates"
  #   }

  #   egress {
  #     from_port   = 443
  #     to_port     = 443
  #     protocol    = "tcp"
  #     cidr_blocks = ["0.0.0.0/0"]
  #     description = "HTTPS outbound for package updates"
  #   }

  tags = {
    Name = "${var.spoke-prefix}-2-session-manager-sg"
  }
}

# Egress rule for HTTPS traffic to VPC endpoints (Session Manager)
resource "aws_vpc_security_group_egress_rule" "spoke2_session_manager_https_egress" {
  security_group_id = aws_security_group.spoke2_session_manager_sg.id
  # The recommended practice is least privilege: restrict outbound traffic to only the necessary destination IPs or endpoint security group for SSM connectivity.
  referenced_security_group_id = data.terraform_remote_state.endpoints.outputs.hub-endpoints-sg-id
  from_port                    = 443
  to_port                      = 443
  ip_protocol                  = "tcp"
  description                  = "HTTPS outbound for Session Manager to VPC endpoints"

  tags = {
    Name = "${var.spoke-prefix}-2-session-manager-https-egress"
  }
}