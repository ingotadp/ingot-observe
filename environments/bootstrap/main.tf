provider "google" {
  project = var.project_id
  region  = var.region
}

module "telemetry_sink" {
  source = "../../modules/telemetry-sink"

  project_id     = var.project_id
  region         = var.region
  retention_days = var.retention_days
}
