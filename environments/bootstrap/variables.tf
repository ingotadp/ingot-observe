variable "project_id" {
  description = "The target Google Cloud project ID hosting IngotADP observability resources."
  type        = string
}

variable "region" {
  description = "The default Google Cloud region."
  type        = string
  default     = "europe-west2"
}

variable "retention_days" {
  description = "Number of days to retain governance audit logs."
  type        = number
  default     = 30
}
