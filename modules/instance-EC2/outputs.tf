#instance-EC2
output "public_servers_dns" {
  description = "Public instance DNS"
  value = [for server in aws_instance.servers: "http://${server.public_dns}}:${var.server_port}"]
}

output "instance_ids" {
  description = "Instance ids"
  value = [for server in aws_instance.servers: server.id]
}