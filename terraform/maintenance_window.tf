# -------------------------------
# SSM Maintenance Window
# -------------------------------
resource "aws_ssm_maintenance_window" "mw" {
  name        = var.mw_name
  description = var.mw_description
  schedule    = var.mw_schedule
  duration    = var.mw_duration
  cutoff      = var.mw_cutoff
  allow_unassociated_targets = false
}


resource "aws_ssm_maintenance_window_target" "mw_target" {
  window_id     = aws_ssm_maintenance_window.mw.id
  name          = "${var.mw_name}-targets"
  resource_type = "INSTANCE"

  targets {
    key    = "tag:${var.target_tag_key}"
    values = [var.target_tag_value]
  }
}


# Task: run or reboot

locals {
  run_command_document = "AWS-RunShellScript"
  run_commands = var.task_type == "reboot" ?
    ["sudo /sbin/shutdown -r +1 || sudo reboot || echo 'reboot failed'"] :
    var.commands
}

resource "aws_ssm_maintenance_window_task" "mw_task" {
  window_id        = aws_ssm_maintenance_window.mw.id
  task_arn         = local.run_command_document
  service_role_arn = var.service_role_arn

  targets {
    key    = "WindowTargetIds"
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

  priority        = var.priority
  max_concurrency = var.max_concurrency
  max_errors      = var.max_errors
}
