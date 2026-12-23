variable "execution_role_arn" {
  description = "ARN of the task execution role"
  type        = string
}

variable "task_role_arn" {
  description = "ARN of the task role"
  type        = string
}

variable "efs_file_system_id" {
  description = "ID of the EFS file system to mount"
  type        = string
}
