provider "aws" {
  region = "eu-west-1"
}

module "ecs_task" {
  source = "../../"

  name               = "example-complete"
  cpu                = 512
  memory             = 1024
  execution_role_arn = var.execution_role_arn
  task_role_arn      = var.task_role_arn

  container_definitions = jsonencode([
    {
      name      = "app"
      image     = "public.ecr.aws/nginx/nginx:stable"
      essential = true
      mountPoints = [
        {
          sourceVolume  = "data"
          containerPath = "/data"
          readOnly      = false
        }
      ]
    }
  ])

  volumes = [
    {
      name = "data"
      efs_volume_configuration = {
        file_system_id = var.efs_file_system_id
      }
    }
  ]

  tags = {
    Environment = "STG"
  }
}
