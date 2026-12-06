# Lab 01 — Validate GPU access and computation

**Environment:** Windows PowerShell, compatible NVIDIA GPU and driver, Docker Desktop running Linux containers with WSL2 backend. Internet access is needed to pull images. No Kubernetes installation or CUDA Toolkit installation on Windows is required for this lab.

## Step 1 — Detect the GPU

```powershell
nvidia-smi
```

Record the model, driver version, CUDA compatibility, VRAM and utilisation. If unavailable, use `Get-CimInstance Win32_VideoController | Select-Object Name` to identify hardware and check the host driver.

## Step 2 — Verify Docker and WSL

```powershell
wsl -l -v
docker version
```

Confirm Docker Desktop uses the WSL2 engine and Linux containers. A separate Ubuntu distribution is optional for this Docker lab. If one exists, run `nvidia-smi` inside it to check Linux access.

## Step 3 — Compare container access

```powershell
docker run --rm ubuntu nvidia-smi
docker run --rm --gpus all ubuntu nvidia-smi
```

The first command may fail because the utility is missing; the second may expose GPU information through runtime integration. A missing utility alone is not proof of absent GPU access. Exact behaviour varies by runtime. Proceed to actual computation for stronger validation.

## Step 4 — Run a CUDA simulation

```powershell
docker pull nvcr.io/nvidia/k8s/cuda-sample:nbody
docker run --rm --gpus all nvcr.io/nvidia/k8s/cuda-sample:nbody nbody -gpu -benchmark
```

Instructor's successful output (excerpt):

```text
GPU Device 0: "Ampere" with compute capability 8.6
Compute 8.6 CUDA device: [NVIDIA GeForce RTX 3050 Laptop GPU]
16384 bodies, total time for 10 iterations: 13.942 ms
= 192.541 billion interactions per second
= 3850.812 single-precision GFLOP/s at 20 flops per interaction
```

Your timing and throughput will vary. The CUDA sample itself warns against using it for definitive performance measurements. Success means it identifies the GPU, completes the simulation and exits without errors.

## Step 5 — Capture evidence

Record GPU model, driver, CUDA compatibility, Docker version, simulation completion and any errors. Optionally run `nvidia-smi -l 1` in another terminal and stop with Ctrl+C. A short workload may finish before a utilisation sample is captured.

## Cleanup

`--rm` automatically removes completed containers. Images remain cached. If no longer needed, optionally run `docker image rm nvcr.io/nvidia/k8s/cuda-sample:nbody` (do not remove images required by other labs).

## Automated validation

Run `./scripts/validate-gpu.ps1` from this episode directory in PowerShell, subject to your normal execution policy. The script checks host detection, Docker connectivity and actual CUDA computation. It has not been executed as a whole on the instructor's machine.

[Back to episode](README.md)
