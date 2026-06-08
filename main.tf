module "vpc" {
    source = "./module/vpc"
    project_name = var.project_name
    environment  = var.environment
    vpc_cidr  = var.vpc_cidr
    public_subnet_cidrs = var.public_subnet_cidrs
} 

module "" {
    source = "./module/ec2"
    ami_id = var.ami
    instance_type = var.instance_type
    subnet_id = var.subnet_id
} 

module "s3" {
    source = "./module/s3"
    bucket_name = var.bucket_name
} 