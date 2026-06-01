resource "aws_ecr_repository" "flask" {
  name = "aws-backend-repo"
}

resource "aws_ecr_repository" "express" {
  name = "aws-frontend-repo"
}