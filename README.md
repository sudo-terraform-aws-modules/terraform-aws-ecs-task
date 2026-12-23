<!-- prettier-ignore-start -->
# terraform-aws-ecs-task

| [![Terraform CI](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-task/actions/workflows/main.yml/badge.svg)](https://github.com/sudo-terraform-aws-modules/terraform-aws-ecs-task/actions/workflows/main.yml) | [![Terraform](https://img.shields.io/badge/terraform-%3E%3D1.3.0-7B42BC?logo=terraform)](versions.tf) | [![AWS provider](https://img.shields.io/badge/aws%20provider-%3E%3D6.0.0-FF9900)](versions.tf) | [![License](https://img.shields.io/github/license/sudo-terraform-aws-modules/terraform-aws-ecs-task)](LICENSE) |
| --- | --- | --- | --- |

<img width="600" alt="SUDO x AWS" src="https://github.com/user-attachments/assets/f7044ff9-afce-4811-91c6-2f3c95635abb" />

Creates an AWS ECS Task Definition with support for Fargate and EC2 launch types, EFS volumes, IAM roles, and configurable networking.

## Usage

### Basic Fargate Task

```hcl
module "container" {
  source  = "sudo-terraform-aws-modules/ecs-container/aws"
  version = "2.0.0"

  name   = "app"
  image  = "nginx:latest"
  cpu    = 256
  memory = 512
}

module "task" {
  source  = "sudo-terraform-aws-modules/ecs-task/aws"
  version = "2.0.0"

  name                  = "my-task"
  cpu                   = 256
  memory                = 512
  container_definitions = module.container.container_definition_json_list
}
```

### Task with IAM Roles and Logging

```hcl
module "task" {
  source  = "sudo-terraform-aws-modules/ecs-task/aws"
  version = "2.0.0"

  name                  = "my-task"
  cpu                   = 512
  memory                = 1024
  container_definitions = module.container.container_definition_json_list
  execution_role_arn    = module.execution_role.arn
  task_role_arn         = module.task_role.arn

  tags = { Environment = "prod" }
}
```

### EC2 Launch Type with EFS Volume

```hcl
module "task" {
  source  = "sudo-terraform-aws-modules/ecs-task/aws"
  version = "2.0.0"

  name                     = "my-task"
  requires_compatibilities = ["EC2"]
  network_mode             = "bridge"
  cpu                      = 512
  memory                   = 1024
  container_definitions    = module.container.container_definition_json_list

  volumes = [
    {
      name = "data"
      efs_volume_configuration = {
        file_system_id = "fs-12345678"
        root_directory = "/data"
      }
    }
  ]
}
```

See [examples/minimal](examples/minimal) and [examples/complete](examples/complete).

## Things to know before you apply

**`container_definitions` must be a JSON array.** Version 1.x took a single JSON object. Pass `container_definition_json_list` from the ecs-container module, or `jsonencode([...])` for several containers.

<!-- prettier-ignore-end -->

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.3.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.0.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.1.0 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 6.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.1.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_ecs_task_definition.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecs_task_definition) | resource |
| [random_string.this](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_container_definitions"></a> [container\_definitions](#input\_container\_definitions) | Container definitions as a JSON array string. Use the ecs-container module's container\_definition\_json\_list output. | `string` | `null` | no |
| <a name="input_cpu"></a> [cpu](#input\_cpu) | (optional) Number of CPU units for the task. Default: 256 | `number` | `256` | no |
| <a name="input_execution_role_arn"></a> [execution\_role\_arn](#input\_execution\_role\_arn) | (optional) IAM role ARN for the ECS container agent to pull images and publish logs | `string` | `null` | no |
| <a name="input_memory"></a> [memory](#input\_memory) | (optional) Amount of memory (in MiB) for the task. Default: 512 | `number` | `512` | no |
| <a name="input_name"></a> [name](#input\_name) | (optional) Task definition family name. Default: randomly generated | `string` | `null` | no |
| <a name="input_network_mode"></a> [network\_mode](#input\_network\_mode) | (optional) Docker networking mode. Default: awsvpc | `string` | `"awsvpc"` | no |
| <a name="input_requires_compatibilities"></a> [requires\_compatibilities](#input\_requires\_compatibilities) | (optional) Launch types the task is compatible with. Default: ["FARGATE"] | `list(string)` | <pre>[<br/>  "FARGATE"<br/>]</pre> | no |
| <a name="input_tags"></a> [tags](#input\_tags) | (optional) Tags to apply to the task definition | `map(string)` | `{}` | no |
| <a name="input_task_role_arn"></a> [task\_role\_arn](#input\_task\_role\_arn) | (optional) IAM role ARN that the task's containers can assume | `string` | `null` | no |
| <a name="input_volumes"></a> [volumes](#input\_volumes) | (optional) Volumes to attach to the task definition. Default: [] | <pre>list(object({<br/>    name      = string<br/>    host_path = optional(string)<br/>    efs_volume_configuration = optional(object({<br/>      file_system_id     = string<br/>      root_directory     = optional(string, "/")<br/>      transit_encryption = optional(string, "ENABLED")<br/>      authorization_config = optional(object({<br/>        access_point_id = optional(string)<br/>        iam             = optional(string, "ENABLED")<br/>      }))<br/>    }))<br/>  }))</pre> | `[]` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_family"></a> [family](#output\_family) | Task definition family name |
| <a name="output_revision"></a> [revision](#output\_revision) | Task definition revision number |
| <a name="output_task_definition_arn"></a> [task\_definition\_arn](#output\_task\_definition\_arn) | Full ARN of the task definition (includes revision) |
| <a name="output_task_definition_arn_without_revision"></a> [task\_definition\_arn\_without\_revision](#output\_task\_definition\_arn\_without\_revision) | ARN of the task definition without the revision suffix |
<!-- END_TF_DOCS -->
