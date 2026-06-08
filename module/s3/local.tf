locals {
    common_tags = {
        project_name= "Terraform-Module"
        Environment = "dev"
    }
    common_name = "${var.project_name}-${var.environment}"
}