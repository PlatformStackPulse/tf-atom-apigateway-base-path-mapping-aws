# -----------------------------------------------------------------------------
# tf-atom-apigateway-base-path-mapping-aws
#
# Single-resource atom: one aws_api_gateway_base_path_mapping, gated by the
# standard `enabled` flag from context.tf. This resource has no tags.
# -----------------------------------------------------------------------------

resource "aws_api_gateway_base_path_mapping" "this" {
  count = local.enabled ? 1 : 0

  api_id      = var.api_id
  domain_name = var.domain_name
  stage_name  = var.stage_name
  base_path   = var.base_path
}
