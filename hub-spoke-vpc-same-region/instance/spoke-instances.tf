data "aws_ami" "spoke-ami" {
  # most_recent = true
  owners = ["735551729366"] # Owned by me

  filter {
    name   = "name" # name / image-id
    values = ["mk-ubuntu*"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

#############################################################
# Spoke Private Instance 01
#############################################################

module "spoke1-ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"

  name                   = var.spoke1-prefix
  ami                    = data.aws_ami.spoke-ami.id
  iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
  vpc_security_group_ids = [aws_security_group.spoke1_session_manager_sg.id]
  subnet_id              = data.terraform_remote_state.vpc.outputs.spoke1-sg-vpc-private-subnets[0]
  create_security_group  = false
  # user_data_replace_on_change = true

  user_data = templatefile("${path.module}/templates/ssm-s3-user-data.sh.tftpl", {})

  depends_on = [
    aws_iam_instance_profile.session_manager_profile
  ]
}

module "spoke2-ec2" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.1"

  name                   = var.spoke2-prefix
  ami                    = data.aws_ami.spoke-ami.id
  iam_instance_profile   = aws_iam_instance_profile.session_manager_profile.name
  vpc_security_group_ids = [aws_security_group.spoke2_session_manager_sg.id]
  subnet_id              = data.terraform_remote_state.vpc.outputs.spoke2-sg-private-subnets[0]
  create_security_group  = false
  # user_data_replace_on_change = true

  user_data = templatefile("${path.module}/templates/ssm-s3-user-data.sh.tftpl", {})

  depends_on = [
    aws_iam_instance_profile.session_manager_profile
  ]
}