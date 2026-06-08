resource "aws_s3_bucket" "bucket" {
    bucket = var.bucket_name

    tags = merge(
        local.common_tags,
        var.s3_tags,{
        Name = local.common_name
    }
 )
}    
