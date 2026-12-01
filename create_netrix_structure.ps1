 LS$ErrorActionPreference = "Stop"

# Run this script from the root of your cloned NETRIX repository.
$files = @'
README.md
LICENSE
.gitignore
.env.example
docker-compose.yml
.github/workflows/ci.yml
docs/architecture.md
docs/system-design.md
docs/api-documentation.md
docs/database-schema.md
docs/network-design.md
docs/setup-guide.md
backend/cmd/server/main.go
backend/internal/config/config.go
backend/internal/handlers/device_handler.go
backend/internal/handlers/metrics_handler.go
backend/internal/handlers/alert_handler.go
backend/internal/services/device_service.go
backend/internal/services/metrics_service.go
backend/internal/services/fault_detection.go
backend/internal/repository/device_repository.go
backend/internal/repository/metrics_repository.go
backend/internal/repository/alert_repository.go
backend/internal/models/device.go
backend/internal/models/metric.go
backend/internal/models/alert.go
backend/internal/middleware/logging.go
backend/internal/database/postgres.go
backend/internal/cache/redis.go
backend/internal/kafka/producer.go
backend/api/routes.go
backend/proto/telemetry.proto
backend/systems/cpp/src/packet_processor.cpp
backend/systems/cpp/include/.gitkeep
backend/systems/cpp/CMakeLists.txt
backend/tests/device_test.go
backend/tests/fault_test.go
backend/go.mod
backend/go.sum
network-agent/src/main.py
network-agent/src/config.py
network-agent/src/discovery/device_discovery.py
network-agent/src/collectors/ping_collector.py
network-agent/src/collectors/snmp_collector.py
network-agent/src/collectors/interface_collector.py
network-agent/src/protocols/tcp_monitor.py
network-agent/src/protocols/udp_monitor.py
network-agent/src/protocols/dns_monitor.py
network-agent/src/grpc_client/telemetry_client.py
network-agent/src/models/telemetry.py
network-agent/tests/test_collectors.py
network-agent/requirements.txt
network-agent/Dockerfile
data-pipeline/src/main.py
data-pipeline/src/config.py
data-pipeline/src/consumers/telemetry_consumer.py
data-pipeline/src/processing/clean_data.py
data-pipeline/src/processing/transform_data.py
data-pipeline/src/spark/telemetry_processor.py
data-pipeline/src/analytics/traffic_analysis.py
data-pipeline/src/analytics/latency_analysis.py
data-pipeline/src/storage/analytics_repository.py
data-pipeline/src/validation/validate_telemetry.py
data-pipeline/src/validation/expectations.py
data-pipeline/airflow/dags/telemetry_pipeline.py
data-pipeline/data/parquet/.gitkeep
data-pipeline/tests/test_processing.py
data-pipeline/requirements.txt
data-pipeline/Dockerfile
database/migrations/001_create_devices.sql
database/migrations/002_create_metrics.sql
database/migrations/003_create_alerts.sql
database/seeds/sample_devices.sql
monitoring/prometheus/prometheus.yml
monitoring/grafana/dashboards/netrix-dashboard.json
infrastructure/docker/Dockerfile.backend
infrastructure/kubernetes/backend.yaml
infrastructure/kubernetes/services.yaml
infrastructure/aws/deployment.md
scripts/start.sh
scripts/stop.sh
scripts/test.sh
'@ -split "`r?`n" | Where-Object { $_.Trim() -ne "" }

$root = (Get-Location).Path
foreach ($relativePath in $files) {
    $fullPath = Join-Path $root $relativePath
    $parent = Split-Path -Parent $fullPath

    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }

    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType File -Path $fullPath | Out-Null
    }
}

Write-Host "NETRIX structure created. Existing files were left unchanged."
Write-Host "Checked $($files.Count) file paths under: $root"
