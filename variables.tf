variable "region" {
  description = "AWS region to deploy to"
  type        = string
  default     = "eu-north-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ssh_public_key_path" {
  description = "Path on local machine to the public key file (.pub)"
  type        = string
  default     = "$env:USERPROFILE\\.ssh\\thejus_key.pub"
}

variable "host_port" {
  description = "Host port the application will use (security group)"
  type        = number
  default     = 5002
}

variable "allowed_ssh_cidr" {
  description = "CIDR for SSH access"
  type        = string
  default     = "0.0.0.0/0"
}