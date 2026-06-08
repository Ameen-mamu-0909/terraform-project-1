variable "project_name" {
    type = string
   
}

variable "environment" {
    type = string
    
}

variable "vpc_cidr" {
    type = string
    
}

variable "public_subnet_cidrs" {
    type = list (string)
}


variable "ami" {
    type = string
}

variable "instance_type" {
    type = string
}

variable "subnet_id" {
    type =  string
} 

variable "bucket_name" {
    type = string
}




