#instance-EC2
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
}

variable "ami_id" {
  description = "AMI id"
  type = string
}

variable "servers" {
  description = "Servers map"
  type = map(object({
    name = string
    subnet_id = string
  }))
}

variable "environment" {
  description = "Working environment"
  type = string
  default = ""
}