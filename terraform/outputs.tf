output "maintenance_window_id" {
  value = aws_ssm_maintenance_window.mw.id
}

output "maintenance_window_target_id" {
  value = aws_ssm_maintenance_window_target.mw_target.id
}

output "maintenance_window_task_id" {
  value = aws_ssm_maintenance_window_task.mw_task.id
}
