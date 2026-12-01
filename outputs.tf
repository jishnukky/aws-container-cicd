output "github_role_arn" {
  description = "Paste this into GitHub as the AWS_ROLE_ARN variable"
  value       = aws_iam_role.github_actions.arn
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}
