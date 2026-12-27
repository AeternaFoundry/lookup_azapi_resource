output "resource_lookup_id" {
  description = "Map of id values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.id }
}
output "resource_lookup_exists" {
  description = "Map of exists values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.exists }
}
output "resource_lookup_headers" {
  description = "Map of headers values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.headers }
}
output "resource_lookup_identity" {
  description = "Map of identity values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.identity }
}
output "resource_lookup_ignore_not_found" {
  description = "Map of ignore_not_found values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.ignore_not_found }
}
output "resource_lookup_location" {
  description = "Map of location values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.location }
}
output "resource_lookup_name" {
  description = "Map of name values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.name }
}
output "resource_lookup_output" {
  description = "Map of output values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.output }
}
output "resource_lookup_parent_id" {
  description = "Map of parent_id values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.parent_id }
}
output "resource_lookup_query_parameters" {
  description = "Map of query_parameters values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.query_parameters }
}
output "resource_lookup_resource_id" {
  description = "Map of resource_id values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.resource_id }
}
output "resource_lookup_response_export_values" {
  description = "Map of response_export_values values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.response_export_values }
}
output "resource_lookup_retry" {
  description = "Map of retry values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.retry }
}
output "resource_lookup_tags" {
  description = "Map of tags values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.tags }
}
output "resource_lookup_type" {
  description = "Map of type values across all resource_lookup, keyed the same as var.resource_lookup"
  value       = { for k, v in data.azapi_resource.resource_lookup : k => v.type }
}

