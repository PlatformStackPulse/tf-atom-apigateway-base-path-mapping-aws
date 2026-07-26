# -----------------------------------------------------------------------------
# Complete example: tf-atom-apigateway-base-path-mapping-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "base_path_mapping" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "api-map"

  api_id      = "abc123def4"
  domain_name = "api.example.com"
  stage_name  = "prod"
  base_path   = "v1"
}

output "mapping_id" {
  description = "Id of the base path mapping."
  value       = module.base_path_mapping.id
}
