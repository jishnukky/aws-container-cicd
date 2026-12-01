variable "region" {
  type    = string
  default = "ap-southeast-2"
}

variable "github_repo" {
  description = "Your GitHub repository as owner/name. Only this repo's main branch may deploy."
  type        = string
  default     = "jishnukky/aws-container-cicd"
}
