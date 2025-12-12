variable "env" {
  description = "Environment name (dev, stage, prod)"
  type        = string
}

variable "region" {
  description = "AWS region"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "min_size" {
  description = "ASG minimum capacity"
  type        = number
}

variable "max_size" {
  description = "ASG maximum capacity"
  type        = number
}

variable "desired_capacity" {
  description = "ASG desired capacity"
  type        = number
}

variable "app_subnets" {
  description = "List of private app subnets where EC2 will run"
  type        = list(string)
}

variable "app_sg_id" {
  description = "Security group ID for EC2 instances"
  type        = string
}
