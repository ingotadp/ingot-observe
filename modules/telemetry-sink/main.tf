resource "google_logging_project_bucket_config" "audit" {
  project        = var.project_id
  location       = var.region
  bucket_id      = var.bucket_id
  retention_days = var.retention_days
  description    = "Dedicated regional log bucket for IngotADP governance, WIF, and spoke telemetry."
}

resource "google_logging_project_sink" "audit_sink" {
  name        = "ingot-governance-audit-sink"
  project     = var.project_id
  destination = "logging.googleapis.com/projects/${var.project_id}/locations/${var.region}/buckets/${google_logging_project_bucket_config.audit.bucket_id}"
  filter      = "logName:\"cloudaudit.googleapis.com\" OR logName:\"ingotadp-otel-collector\""

  unique_writer_identity = true
}

resource "google_logging_metric" "governance_audit_events" {
  name        = "ingot_governance_audit_events"
  project     = var.project_id
  description = "Counts IngotADP governance, WIF federation, and spoke audit log entries."
  filter      = "logName:\"cloudaudit.googleapis.com\" OR logName:\"ingotadp-otel-collector\""

  metric_descriptor {
    metric_kind = "DELTA"
    value_type  = "INT64"
    unit        = "1"
  }
}

resource "google_monitoring_dashboard" "ingot_overview" {
  project = var.project_id
  dashboard_json = jsonencode({
    displayName = "IngotADP Governance & Telemetry Overview"
    gridLayout = {
      columns = "2"
      widgets = [
        {
          title = "IngotADP Governance & Audit Log Rate"
          xyChart = {
            dataSets = [
              {
                timeSeriesQuery = {
                  timeSeriesFilter = {
                    filter = "metric.type=\"logging.googleapis.com/user/${google_logging_metric.governance_audit_events.name}\""
                    aggregation = {
                      alignmentPeriod  = "300s"
                      perSeriesAligner = "ALIGN_RATE"
                    }
                  }
                }
                plotType = "LINE"
              }
            ]
          }
        }
      ]
    }
  })
}
