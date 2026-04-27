variable "instance_name" {
    description = "value of the EC2 instances Name tag"
    type = string
    default = "learn-terraform"
  
}

variable "instance_type" {
    description = "The EC2 instace type"
    type = string
    default = "t2.micro"
  
}