variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-221"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}
