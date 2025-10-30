variable "aws_region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region"
}

variable "mw_name" {
  type        = string
  description = "Maintenance window name"
}

variable "mw_description" {
  type        = string
  description = "Description of the maintenance window"
}

variable "mw_schedule" {
  type        = string
  description = "CRON or rate expression for the maintenance window"
}

variable "mw_duration" {
  type        = number
  description = "Duration of maintenance window in minutes"
}

variable "mw_cutoff" {
  type        = number
  description = "Cutoff time in minutes before window end"
}

variable "target_tag_key" {
  type        = string
  description = "Tag key for identifying target instances"
}

variable "target_tag_value" {
  type        = list(string)
  description = "Tag values for identifying target instances"
}

variable "task_type" {
  type        = string
  default     = "reboot"
  description = "Type of task to perform (reboot or run_command)"
}

variable "commands" {
  type        = list(string)
  default     = []
  description = "List of commands if task_type is run_command"
}

variable "reason" {
  type        = string
  description = "Reason for maintenance task"
}

variable "max_concurrency" {
  type        = string
  default     = "2"
}

variable "max_errors" {
  type        = string
  default     = "1"
}

variable "priority" {
  type        = number
  default     = 1
}

variable "environment" {
  type        = string
  description = "Deployment environment (e.g., dev, staging, prod)"
  default     = "dev"
}

variable "service_role_arn" {
  type        = string
  description = "IAM role ARN used by SSM Maintenance Window to run tasks"
}
