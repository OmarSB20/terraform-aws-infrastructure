#loadBalancer
data "aws_vpc" "default" {
  default = true
}

resource "aws_lb" "alb" {
  load_balancer_type = "application"
  name               = "terraform-alb-${var.environment}"
  security_groups    = [aws_security_group.sg_alb.id]
  subnets            = var.subnet_ids

  tags = {
    name = "alb-${var.environment}"
  }
}

resource "aws_security_group" "sg_alb" {
  name = "security-group-alb-${var.environment}"

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "${var.lb_port} port access"
    from_port   = var.lb_port
    to_port     = var.lb_port
    protocol    = "TCP"
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "${var.server_port} port access"
    from_port   = var.server_port
    to_port     = var.server_port
    protocol    = "TCP" 
  }

  tags = {
    name = "security-group-alb-${var.environment}"
  }
}

resource "aws_lb_target_group" "this" {
  name      = "lb-tg-${var.environment}"
  port      = var.server_port
  vpc_id    = data.aws_vpc.default.id
  protocol  = "HTTP"

  health_check {
    enabled     = true
    matcher     = "200"
    path        = "/"
    port        = "${var.server_port}"
    protocol    = "HTTP"
  }

  tags = {
    name = "lb-tg-${var.environment}"
  }
}

resource "aws_lb_target_group_attachment" "servers" {
  count = length(var.instance_ids)

  target_group_arn  = aws_lb_target_group.this.arn
  target_id         = element(var.instance_ids, count.index)
  port              = var.server_port
}

resource "aws_lb_listener" "this" {
  load_balancer_arn = aws_lb.alb.arn
  port              = var.lb_port
  protocol          = "HTTP"

  default_action {
    target_group_arn    = aws_lb_target_group.this.arn
    type                = "forward"
  }

  tags = {
    name = "lb-listener-${var.environment}"
  }
}