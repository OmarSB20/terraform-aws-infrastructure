#instance-EC2
resource "aws_instance" "servers" {
  for_each = var.servers

  ami                       = var.ami_id
  instance_type             = "t3.micro"
  subnet_id                 = each.value.subnet_id
  vpc_security_group_ids    = [ aws_security_group.my_security_group.id ]
  user_data = <<-EOF
                #!/bin/bash
                echo "Helllow ${each.value.name}" > index.html
                nohup busybox httpd -f -p ${var.server_port} &
                EOF
  tags = {
    Name = "${each.value.name}-${var.environment}"
  }
}

resource "aws_security_group" "my_security_group" {
  name = "instances-sg-${var.environment}"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description     = "${var.server_port} port access"
    from_port       = var.server_port
    to_port         = var.server_port
    protocol        = "TCP"
  }

  tags = {
    Name = "instances-sg-${var.environment}"
  }
}