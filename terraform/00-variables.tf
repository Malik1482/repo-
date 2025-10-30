variable "aws_region" {
  type    = string
  description = "AWS region"
  default = "us-east-1"
}

variable "environment" {
  type = string
  default = "production"
}

variable "tfstate_bucket" {
  type = string
  description = "S3 bucket for terraform state"
}

variable "tfstate_lock_table" {
  type = string
  description = "DynamoDB table for state locking"
}

variable "mw_name" { type = string }
variable "mw_description" { type = string }
variable "mw_schedule" { type = string }
variable "mw_duration" { type = number }
variable "mw_cutoff" { type = number }

variable "instance_ids" { type = list(string) default = [] }
variable "target_tag_key" { type = string default = "" }
variable "target_tag_value" { type = string default = "" }

variable "task_type" { type = string default = "reboot" }
variable "commands" { type = list(string) default = [] }
variable "reason" { type = string default = "" }

variable "max_concurrency" { type = string default = "1" }
variable "max_errors" { type = string default = "1" }
variable "priority" { type = number default = 1 }

# Optional: tags
variable "common_tags" { type = map(string) default = {} }
