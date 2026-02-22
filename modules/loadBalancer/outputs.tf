#loadBalancer
output "dns_load_balancer" {
  description = "LoadBalancer public DNS"
  value = "http://${aws_lb.alb.dns_name}:${var.lb_port}"
}