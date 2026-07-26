mock_provider "aws" {}

# Standard tf-label inputs shared by every run block below.
variables {
  namespace   = "eg"
  stage       = "test"
  name        = "thing"
  api_id      = "abc123def4"
  domain_name = "api.example.com"
}

run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should report enabled = true when enabled is left at its default."
  }

  assert {
    condition     = length(aws_api_gateway_base_path_mapping.this) == 1
    error_message = "Exactly one aws_api_gateway_base_path_mapping should be planned when enabled."
  }
}

run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "Module should report enabled = false when enabled = false is passed."
  }

  assert {
    condition     = length(aws_api_gateway_base_path_mapping.this) == 0
    error_message = "No aws_api_gateway_base_path_mapping should be planned when disabled."
  }

  assert {
    condition     = output.id == null
    error_message = "id output should be null when the module is disabled."
  }
}
