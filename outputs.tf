output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "group" {
  description = "Name of the group"
  value       = try(aws_iam_group_membership.this[0].group, null)
}

output "users" {
  description = "List of users in the group"
  value       = try(aws_iam_group_membership.this[0].users, null)
}
