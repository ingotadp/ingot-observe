variable "project_id" {
  description = "The Google Cloud project ID hosting IngotADP telemetry resources."
  type        = string
}

variable "region" {
  description = "The Google Cloud region for regional Cloud Logging buckets."
  type        = string
  default     = "europe-west2"
}

variable "bucket_id" {
  description = "The identifier for the dedicated governance audit Cloud Logging bucket."
  type        = string
  default     = "ingot-governance-audit"
}

variable "retention_days" {
  description = "Number of days to retain governance audit logs."
  type        = number
  default     = 30
}
