terraform {
  backend "s3" {
    bucket         = "projectmq-ecs-tf-state-2026"
    key            = "ecs-project/dev/terraform.tfstate"
    region         = "eu-central-1"
    use_lockfile   = true
    encrypt        = true
  }
}