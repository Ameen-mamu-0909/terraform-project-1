variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
}

variable "project_name" {
    type = string 
    default = "coffee-shop"
}

variable "environment" {
    type = string
    default = "dev"
} 

variable "vpc_tags" {
    type = map(string) 
    default = {} 
} 

variable "igw_tags" {
    type = map(string)
    default = {
        Name = "Main-gate"
    }
}

variable "public_subnet_cidrs" {
    type = list (string)
    default = [
        "10.0.1.0/24",
        "10.0.2.0/24"
    ]
}

variable "availability_zones" {
    type =  list (string)
    default = [
        "us-east-1a",
        "us-east-1b"
    ]
} 

variable "tags" {
    type = map (string)
    default = {} 
} 

variable "private_subnet_cidrs" {
    type = list (string)
    default = [
        "10.0.11.0/24",
        "10.0.22.0/24"
    ]
}

variable "zone_ids" {
    type = list (string)
    default = [
        "us-east-1a",
        "us-east-1b"
    ]
}

variable "vpc_tags_1" {
    type = map(string)
    default = {}
}

variable "tags_table" {
    type = map (string) 
    default = {}
}

variable "tags_route" {
    type = map (string)
    default = {}
}

