# terraform {
#   backend "s3" {
#     bucket = "your-tf-state-bucket"
#     key    = "ecs-project/terraform.tfstate"
#     region = "eu-north-1"
#   }
# }