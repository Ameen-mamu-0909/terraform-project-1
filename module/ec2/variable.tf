variable "ami_id" {
  type    = string
  default = "ami-00e801948462f718a"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "subnet_id" {
  type    = string
  default = "subnet-0f3560bfdb9b5630d"
}

variable "ec2_tags" {
  type = map(string)
  default = {
    Name      = "ameen"
    terraform = "true"
  }
}

variable "sg_tags" {
  type    = string
  default = "allow_ssh"
}

variable "ingress_from_port" {
  type    = number
  default = 80
}

variable "ingress_to_port" {
  type    = number
  default = 80
}

variable "ingress_protocol" {
  type    = string
  default = "tcp"
}

variable "ingress_cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}

variable "egress_from_port" {
  type    = number
  default = 0
}

variable "egress_to_port" {
  type    = number
  default = 0
}

variable "egress_protocol" {
  type    = string
  default = "-1"
}

variable "egress_cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}