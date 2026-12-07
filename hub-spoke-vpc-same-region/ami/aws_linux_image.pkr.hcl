source "amazon-ebs" "ubuntu-singapore" {
  ami_name = "${var.owner}-ubuntu-sgp-{{timestamp}}"
  region = var.aws_region[0]
  instance_type = var.aws_instance_type
#   ami_groups = ["all"] # makes AMI public
  tags = {
    Name = "${var.owner}-ubuntu-sgp"
  }
  source_ami_filter {
      filters = {
        virtualization-type = "hvm"
        name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
        root-device-type = "ebs"
      }
      owners = ["099720109477"]
      most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ubuntu"
}
source "amazon-ebs" "ubuntu-tokyo" {
  ami_name = "${var.owner}-ubuntu-tyo-{{timestamp}}"
  region = var.aws_region[1]
  instance_type = var.aws_instance_type
#   ami_groups = ["all"] # makes AMI public
  tags = {
    Name = "${var.owner}-ubuntu-tyo"
  }
  source_ami_filter {
      filters = {
        virtualization-type = "hvm"
        name = "ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"
        root-device-type = "ebs"
      }
      owners = ["099720109477"]
      most_recent = true
  }
  communicator = "ssh"
  ssh_username = "ubuntu"
}

build {
  sources = [
    "source.amazon-ebs.ubuntu-singapore",
    "source.amazon-ebs.ubuntu-tokyo"
  ]

  provisioner "shell" {
    inline = [
      "sleep 10",
      "sudo snap remove amazon-ssm-agent"
    ]
  }
}
