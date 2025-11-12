variable "region" {
  default = "ap-southeast-2"
}

variable "instance_type" {
  default = "t3.micro"
}

variable "ami" {
  # Amazon Linux 2 AMI (sydney)
  default = "ami-038013fbee7451346"
}

variable "key_name" {
  description = "Existing AWS key pair name"
  type        = string
  default     = "k8s"   # ✅ Change this to your actual key name
}


