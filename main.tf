# -----------------------------------------------------
# Atom: IAM Group Membership
# Adds IAM users to an IAM group.
# -----------------------------------------------------
resource "aws_iam_group_membership" "this" {
  count = module.this.enabled ? 1 : 0

  name  = module.this.id
  group = var.group_name
  users = var.user_names
}
