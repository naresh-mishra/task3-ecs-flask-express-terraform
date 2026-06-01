output "flask_repo_url" {
  value = aws_ecr_repository.flask.repository_url
}

output "express_repo_url" {
  value = aws_ecr_repository.express.repository_url
}