provider "aws" {
  region = "eu-west-1"
}

module "ecs_task" {
  source = "../../"

  name = "example-minimal"

  container_definitions = jsonencode([
    {
      name      = "app"
      image     = "public.ecr.aws/nginx/nginx:stable"
      essential = true
    }
  ])
}
