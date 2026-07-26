output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id of the base path mapping."
  value       = try(aws_api_gateway_base_path_mapping.this[0].id, null)
}
