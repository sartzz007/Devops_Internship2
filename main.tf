resource "aws_security_group" "ssh_sg" {
  name = "allow_ssh"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "my_ec2" {
  ami           = "ami-03f4878755434977f"  # Amazon Linux 2 (Mumbai)
  instance_type = var.instance_type
  key_name      = "day2-key"
"

  vpc_security_group_ids = [aws_security_group.ssh_sg.id]

  tags = {
    Name = "Day2-Terraform-EC2"
  }
}
