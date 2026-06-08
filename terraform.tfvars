project_name = "terraform-project"
environment  = "dev"

vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
] 

ami = "ami-00e801948462f718a"
instance_type = "t3.micro"
subnet_id = "subnet-0f3560bfdb9b5630d" 

bucket_name = "ameen-terraform-bucket-2026" 