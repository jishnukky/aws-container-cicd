# Project 4: Container App with CI/CD on AWS

A Python web app packaged with Docker and deployed automatically to Amazon ECS Fargate.
Every push to `main` builds a new image, pushes it to Amazon ECR and rolls it out to ECS,
with no manual steps and no long-lived AWS keys.

## Pipeline

```
git push (main)
   -> GitHub Actions
        1. Log in to AWS with OIDC (temporary credentials)
        2. docker build (tagged with the Git commit ID)
        3. docker push to Amazon ECR
        4. aws ecs update-service --force-new-deployment
        5. Wait until the service is stable, print the app URL
   -> Amazon ECS Fargate runs the new container
```

## Repository layout

| Path | Contents |
| --- | --- |
| `app/` | Flask app, `requirements.txt`, `Dockerfile` |
| `infra/` | Terraform: VPC, security group, ECR, ECS cluster/service/task definition, IAM roles, GitHub OIDC |
| `.github/workflows/deploy.yml` | The CI/CD pipeline |

## Security

- GitHub Actions assumes an IAM role through OIDC; no access keys are stored in GitHub.
- The role trusts only this repository's `main` branch.
- The role can push to one ECR repository and update one ECS service (least privilege).
- ECR scans every image on push.

## Run it

```bash
cd infra
terraform init
terraform apply      # prints github_role_arn
```

Add `github_role_arn` as a repository variable named `AWS_ROLE_ARN`
(Settings > Secrets and variables > Actions > Variables), then push to `main`.
The workflow summary shows the app URL.

Clean up with `terraform destroy` in `infra/`.

## Cost

One Fargate task (0.25 vCPU, 0.5 GB) and a small ECR repository: a few cents per hour.
No NAT gateway or load balancer.
