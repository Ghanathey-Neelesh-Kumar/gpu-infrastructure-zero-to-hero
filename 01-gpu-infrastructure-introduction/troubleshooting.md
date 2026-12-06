# Troubleshooting playbook

![Diagnostic flow](diagrams/06-troubleshooting.svg)

| Symptom | Check | Next action |
|---|---|---|
| Host `nvidia-smi` fails | NVIDIA hardware and Windows driver | Check Device Manager and compatible host driver |
| Docker daemon unreachable | `docker version` | Start Docker Desktop and verify Linux container mode |
| GPU request fails | Docker WSL2 backend, host driver, WSL status | Check Docker GPU prerequisites and restart after supported updates |
| `nvidia-smi` not found in container | Utility availability | Run the CUDA sample; do not infer GPU absence solely from missing utility |
| CUDA driver compatibility error | Driver vs image runtime requirements | Choose a compatible image or supported driver update |
| CUDA out of memory | VRAM use, model size, batch size | Reduce workload memory demand or choose larger GPU |
| Kubernetes pod Pending (preview) | `kubectl describe pod`, node allocatable GPUs | Check resource request, plugin, capacity and scheduling constraints |
| Framework says CUDA unavailable | Framework build and device allocation | Verify CUDA-enabled build and container GPU access |

Do not reinstall drivers blindly or install native Linux display drivers inside WSL2. Preserve error output and change one variable at a time. Kubernetes remedies are conceptual until a supported GPU cluster is configured.
