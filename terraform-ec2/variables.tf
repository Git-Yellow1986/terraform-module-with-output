variable "ami_id" {
  type = string
}
# Optional, default value is t2.micro. User can always override
# t3.micro, t3.small, t3.medium
variable "instance_type" {
  type    = string
  default = "t3.micro"
  validation {
    condition     = contains(["t3.micro", "t3.small", "t3.medium"], var.instance_type)
    error_message = "instance_type can only be one of t3.micr, t3.small and t3.medium"
  }
}

variable "security_group" {
  type = list(string)
}
