#prod
output "public_lb_dns" {
  description = "Public load balancer DNS"
  value       = module.loadBalancer.dns_load_balancer
}