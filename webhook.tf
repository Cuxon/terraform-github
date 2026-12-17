resource "github_repository_webhook" "lab" {
  repository = github_repository.lab.name

  configuration {
    url          = var.webhook_url
    content_type = "json"
    insecure_ssl = false
  }

  active = false
  events = ["issues", "pull_request"]
}
