<a href="https://github.com/ingotadp/ingot-observe">
    <img
        src="/assets/banners/main-banner.png"
        alt="A Modern, Highly Modular Hub-and-Spoke Application Delivery Platform (ADP)"
        width="1100"
        height="250"
        loading="lazy"
    />
</a>

# Ingot - Observe

[![CI](https://github.com/ingotadp/ingot-observe/actions/workflows/lint.yml/badge.svg)](https://github.com/ingotadp/ingot-observe/actions/workflows/lint.yml)
[![Security Gate](https://github.com/ingotadp/ingot-observe/actions/workflows/security-gate.yml/badge.svg)](https://github.com/ingotadp/ingot-observe/actions/workflows/security-gate.yml)
[![Licence: MIT](https://img.shields.io/badge/Licence-MIT-green.svg)](https://github.com/ingotadp/ingot-observe/blob/main/LICENSE)

<div align="justify">

> Pipeline telemetry, metrics scraping, and deployment health monitoring for [**IngotADP**](https://github.com/ingotadp).   

</div>

## Overview

<div align="justify">

`ingot-observe` is the telemetry and governance observability spoke of the IngotADP platform. It provisions cloud telemetry sinks via Terraform and configures an OpenTelemetry Collector pipeline (`otel-collector-config.yaml`) to ingest, process, and route pipeline metrics, distributed traces, and runtime health telemetry across [`ingot-build`](https://github.com/ingotadp/ingot-build) and [`ingot-sandbox`](https://github.com/ingotadp/ingot-sandbox). All infrastructure changes authenticate keylessly via Google Cloud Workload Identity Federation (WIF) managed by [`ingot-core`](https://github.com/ingotadp/ingot-core) and are gated pre-merge by Policy-as-Code enforcement from [`ingot-secure`](https://github.com/ingotadp/ingot-secure).   

</div>

## Repository Structure

```text
ingot-observe/
├── .github/workflows/          # CI, security gate, and speculative Terraform plan pipelines
├── config/
│   └── otel-collector-config.yaml  # OpenTelemetry Collector receiver, processor, and exporter pipeline
├── environments/
│   └── bootstrap/              # Root Terraform configuration and remote GCS state backend
└── modules/
    └── telemetry-sink/         # Reusable Terraform module for telemetry ingestion and log/metric sinks
```

## CI/CD & Governance Workflows

| Workflow | Trigger | Purpose |
| :--- | :--- | :--- |
| `lint.yml` | Pull Request | Runs `terraform fmt`, `terraform validate`, and static linting across `environments/` and `modules/`. |
| `security-gate.yml` | Pull Request | Invokes the reusable `ingot-secure` gate (OPA/Conftest Rego policies, Trivy IaC scan, and Gitleaks). |
| `plan.yml` | Pull Request | Generates a speculative Terraform plan against the observability remote state backend. |
| `apply.yml` | Push / Dispatch | Validates the compiled plan with Conftest and deploys the telemetry sink infrastructure. |

# Licence

<div align="justify">

The `ingot-observe` repository is open source and provided under the [MIT License](https://github.com/ingotadp/ingot-observe/blob/main/LICENSE).   

</div>
