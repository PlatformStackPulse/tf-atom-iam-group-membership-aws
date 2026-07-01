# Unit Tests — tf-atom-iam-group-membership-aws
#
# These tests use a mock provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
#
# Assertions target plan-KNOWN values only (tf-label id, resource count,
# input pass-throughs). Computed attributes (arn/unique id) are unknown
# under a mock provider and are intentionally NOT asserted on.

mock_provider "aws" {}

variables {
  # tf-label context (drives module.this.id => "eg-test-thing")
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module-specific required inputs
  group_name = "developers"
  user_names = ["alice", "bob"]
}

# ---------------------------------------------------------------------------
# Test: enabled module creates exactly one membership with the expected wiring
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = length(aws_iam_group_membership.this) == 1
    error_message = "Expected exactly one aws_iam_group_membership when enabled."
  }

  assert {
    condition     = aws_iam_group_membership.this[0].name == "eg-test-thing"
    error_message = "Membership name should be the tf-label id 'eg-test-thing'."
  }

  assert {
    condition     = aws_iam_group_membership.this[0].group == "developers"
    error_message = "Membership group should equal the group_name input."
  }

  assert {
    condition     = length(aws_iam_group_membership.this[0].users) == 2
    error_message = "Membership should contain both supplied user names."
  }
}

# ---------------------------------------------------------------------------
# Test: disabled module creates no resources
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_iam_group_membership.this) == 0
    error_message = "No membership resource should be created when enabled = false."
  }

  assert {
    condition     = output.group == null
    error_message = "group output should be null when the module is disabled."
  }
}
