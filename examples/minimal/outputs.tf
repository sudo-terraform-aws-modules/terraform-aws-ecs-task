output "task_definition_arn" {
  description = "ARN of the task definition"
  value       = module.ecs_task.task_definition_arn
}
