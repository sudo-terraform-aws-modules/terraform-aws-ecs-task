# Unit tests run against mock providers, so they need no AWS credentials.

mock_provider "aws" {}
mock_provider "random" {}

variables {
  name                  = "unit-test"
  container_definitions = "[{\"name\":\"app\",\"image\":\"nginx\",\"essential\":true}]"
}

run "defaults" {
  command = plan

  assert {
    condition     = aws_ecs_task_definition.this.network_mode == "awsvpc" && aws_ecs_task_definition.this.requires_compatibilities == toset(["FARGATE"])
    error_message = "The default must be a Fargate task on awsvpc."
  }
}

run "efs_encrypted_in_transit" {
  command = plan

  variables {
    volumes = [
      {
        name                     = "data"
        efs_volume_configuration = { file_system_id = "fs-12345678" }
      }
    ]
  }

  assert {
    condition     = one(aws_ecs_task_definition.this.volume).efs_volume_configuration[0].transit_encryption == "ENABLED"
    error_message = "EFS transit encryption must be on by default."
  }
}

run "rejects_invalid_network_mode" {
  command = plan

  variables {
    network_mode = "overlay"
  }

  expect_failures = [var.network_mode]
}
