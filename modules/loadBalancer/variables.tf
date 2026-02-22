#loadBalancer
variable "subnet_ids" {
  description = "Subnets used by the loadbalancer"
  type = set(string)
}

variable "instance_ids" {
  description = "EC2 instance ids"
  type = list(string)
}

variable "server_port" {
    description = "EC2 instance port"
    type        = number

    validation {
      condition     = var.server_port > 0 && var.server_port <= 65535
      error_message = "The server port needs to be between 0 and 65535"
    }
}

variable "lb_port" {
    description = "LB port"
    type        = number

    validation {
      condition     = var.lb_port > 0 && var.lb_port <= 65535
      error_message = "The loadbalancer port needs to be between 0 and 65535"
    }
}

variable "environment" {
  description = "Working environment"
  type = string
  default = ""
}