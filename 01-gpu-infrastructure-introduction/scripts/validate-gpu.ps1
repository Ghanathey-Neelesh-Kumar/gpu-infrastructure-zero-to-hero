$ErrorActionPreference = "Stop"
Write-Host "Checking NVIDIA GPU"
nvidia-smi
if ($LASTEXITCODE -ne 0) { throw "Host GPU check failed" }
Write-Host "Checking Docker server"
docker info --format '{{.ServerVersion}}'
if ($LASTEXITCODE -ne 0) { throw "Docker check failed" }
Write-Host "Running CUDA sample"
docker run --rm --gpus all nvcr.io/nvidia/k8s/cuda-sample:nbody nbody -gpu -benchmark
if ($LASTEXITCODE -ne 0) { throw "CUDA sample failed" }
Write-Host "GPU validation completed" -ForegroundColor Green
