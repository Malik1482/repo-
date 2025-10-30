resource "aws_ssm_maintenance_window" "mw" {
  name     = var.mw_name
  description = var.mw_description
  schedule = var.mw_schedule
  duration = var.mw_duration
  cutoff   = var.mw_cutoff
  allow_unassociated_targets = false
  tags = var.common_tags
}

# Target: prefer instance_ids if provided, else tag
resource "aws_ssm_maintenance_window_target" "mw_target" {
  window_id = aws_ssm_maintenance_window.mw.id
  name      = "${var.mw_name}-targets"

  dynamic "targets" {
    for_each = length(var.instance_ids) > 0 ? [1] : []
    content {
      key = "InstanceIds"
      values = var.instance_ids
    }
  }

  dynamic "targets" {
    for_each = length(var.instance_ids) == 0 && length(var.target_tag_key) > 0 ? [1] : []
    content {
      key = "tag:${var.target_tag_key}"
      values = [var.target_tag_value]
    }
  }
}

# Task: choose based on task_type
locals {
  run_command_document = var.task_type == "reboot" ? "AWS-RunShellScript" : "AWS-RunShellScript"
  run_commands = var.task_type == "reboot" ? ["sudo /sbin/shutdown -r +1 || sudo reboot || echo 'reboot failed'"] : var.commands
}

resource "aws_ssm_maintenance_window_task" "mw_task" {
  window_id = aws_ssm_maintenance_window.mw.id
  task_arn  = local.run_command_document
  service_role_arn = aws_iam_role.ssm_mw_role.arn

  targets {
    key = "WindowTargetIds"
    values = [aws_ssm_maintenance_window_target.mw_target.id]
  }

  task_invocation_parameters {
    run_command {
      comment = "Maintenance window task: ${var.reason}"
      parameters = {
        "commands" = local.run_commands
      }
      timeout_seconds = 3600
    }
  }

  priority = var.priority
  max_concurrency = var.max_concurrency
  max_errors = var.max_errors
}
