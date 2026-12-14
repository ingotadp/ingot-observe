output "log_bucket_id" {
  description = "The identifier of the governance audit Cloud Logging bucket."
  value       = module.telemetry_sink.log_bucket_id
}

output "log_sink_writer_identity" {
  description = "The service account identity created for the Cloud Logging audit sink."
  value       = module.telemetry_sink.log_sink_writer_identity
}

output "audit_metric_name" {
  description = "The name of the log-based metric tracking IngotADP governance events."
  value       = module.telemetry_sink.audit_metric_name
}

output "dashboard_id" {
  description = "The resource identifier of the IngotADP Cloud Monitoring dashboard."
  value       = module.telemetry_sink.dashboard_id
}
