#prod
variable "server_port" {
    description = "EC2 instance port"
    type        = number

    validation {
      condition     = var.server_port > 0 && var.server_port <= 65535
      error_message = "The server port needs to be between 0 and 65535"
    }
}

variable "instance_type" {
  description   = "Instance type"
  type          = string
  default = "t3.small"
}

variable "lb_port" {
    description = "LB port"
    type        = number

    validation {
      condition     = var.lb_port > 0 && var.lb_port <= 65535
      error_message = "The loadbalancer port needs to be between 0 and 65535"
    }
}

variable "ubuntu_ami" {
  description   = "AMI per region"
  type          = map(string)
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "environment" {
  description = "Working environment"
  type = string
}

variable "servers" {
  description = "Servers map"
  type = map(object({
    name = string
    az   = string
  }))
}