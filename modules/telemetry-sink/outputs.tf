output "log_bucket_id" {
  description = "The identifier of the governance audit Cloud Logging bucket."
  value       = google_logging_project_bucket_config.audit.bucket_id
}

output "log_sink_writer_identity" {
  description = "The service account identity created for the Cloud Logging audit sink."
  value       = google_logging_project_sink.audit_sink.writer_identity
}

output "audit_metric_name" {
  description = "The name of the log-based metric tracking IngotADP governance events."
  value       = google_logging_metric.governance_audit_events.name
}

output "dashboard_id" {
  description = "The resource identifier of the IngotADP Cloud Monitoring dashboard."
  value       = google_monitoring_dashboard.ingot_overview.id
}
