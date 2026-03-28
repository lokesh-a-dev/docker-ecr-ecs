provider "aws" {
  region = "ap-south-1"
}

resource "aws_ecr_repository" "repo" {
  name = "loki-app"

  image_scanning_configuration {
    scan_on_push = true
  }
}

output "repo_url" {
  value = aws_ecr_repository.repo.repository_url
}