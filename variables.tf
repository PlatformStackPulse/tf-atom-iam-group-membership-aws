variable "group_name" {
  description = "Name of the IAM group"
  type        = string
  validation {
    condition     = length(var.group_name) > 0
    error_message = "group_name must not be empty."
  }
}

variable "user_names" {
  description = "List of IAM user names to add to the group"
  type        = list(string)
  validation {
    condition     = length(var.user_names) > 0
    error_message = "user_names must contain at least one user."
  }
}
