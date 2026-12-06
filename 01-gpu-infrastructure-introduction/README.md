# Episode 01 — GPU Infrastructure Explained for DevOps Engineers

[Series home](../README.md) · [Lab](lab.md) · [Troubleshooting](troubleshooting.md) · [Knowledge check](quiz.md) · [Glossary](glossary.md) · [References](references.md)

## Learning outcomes

Explain GPU infrastructure, distinguish CPU and GPU workloads, identify the driver/CUDA/framework layers, validate real GPU access in Docker and describe how Kubernetes advertises GPUs.

## 1. Traditional vs AI infrastructure

![Traditional and AI infrastructure](diagrams/01-traditional-vs-ai.svg)

Traditional services typically rely on CPU, RAM, storage and networking. AI workloads often add GPUs and GPU memory (VRAM) to accelerate suitable parallel computations. CPUs remain necessary for orchestration, input processing and networking. Not every AI workload needs a GPU.

## 2. CPU vs GPU

![CPU vs GPU](diagrams/02-cpu-vs-gpu.svg)

CPUs are optimised for flexible general-purpose tasks; GPUs favour high-throughput parallel computation. Matrix multiplication is a common example. GPU speedups depend on workload size, precision, transfers, implementation and hardware. Episode 02 will compare measured performance.

## 3. GPU infrastructure stack

![GPU stack](diagrams/03-gpu-stack.svg)

| Layer | Responsibility |
|---|---|
| GPU | Physical accelerator and VRAM |
| Driver | Hardware access and execution |
| CUDA | NVIDIA parallel computing platform and programming model |
| cuBLAS / cuDNN | Optimised linear algebra / deep learning operations |
| PyTorch / TensorFlow | Frameworks that can dispatch accelerated operations |
| Application | Training or inference logic |

The CUDA version displayed by `nvidia-smi` indicates driver compatibility, not proof that a matching CUDA Toolkit is installed. The driver and container libraries must be compatible.

## 4. Containers and GPUs

![Docker GPU access](diagrams/04-docker-gpu.svg)

A GPU-enabled container needs appropriate device access and driver interfaces. On native Linux, NVIDIA Container Toolkit commonly supplies the integration. Docker Desktop on Windows uses WSL2 GPU support. The application can carry CUDA libraries in its image; the host supplies the driver. Do not install a separate Linux NVIDIA display driver in WSL2.

## 5. Hands-on validation

Run the [step-by-step lab](lab.md) to detect hardware and execute a CUDA N-Body simulation. The instructor successfully ran this on an RTX 3050 Laptop GPU with 4 GiB VRAM. The benchmark is a functionality check, not a performance ranking.

## 6. Kubernetes preview

![GPU Kubernetes nodes](diagrams/05-kubernetes-gpu.svg)

An NVIDIA device plugin advertises GPU resources through kubelet. The scheduler selects a node that can satisfy a workload's requested resources. An example container resource fragment (not a complete manifest):

```yaml
resources:
  limits:
    nvidia.com/gpu: 1
```

This requests one advertised GPU resource unit, not one GiB of VRAM. Sharing configurations can change the meaning of the unit. GPU Operator automates management of GPU software components on supported environments. Kubernetes GPU integration is not validated in the instructor's local kind cluster; this episode is conceptual only.

## 7. Production responsibilities

![Operational responsibilities](diagrams/07-operations.svg)

Provision GPU capacity; configure drivers and runtimes; manage scheduling; monitor GPU memory, utilisation and errors; troubleshoot; manage access and optimise cost. A GPU may be detected on the host yet unavailable to an application. Diagnose the layers independently.

![Troubleshooting](diagrams/06-troubleshooting.svg)

## 8. Recap and next steps

Complete the [knowledge check](quiz.md), then read the [glossary](glossary.md). Next episode: CPU vs GPU performance comparison (planned).
