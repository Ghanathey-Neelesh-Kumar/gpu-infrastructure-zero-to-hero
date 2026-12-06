# Knowledge check

Try answering before opening each solution.

### 1. Do GPUs replace CPUs?

<details>
<summary>Answer</summary>

No. CPUs still handle orchestration and general-purpose tasks.

</details>

### 2. Why are GPUs useful for AI?

<details>
<summary>Answer</summary>

Many tensor and matrix operations are parallelisable.

</details>

### 3. Does nvidia-smi prove CUDA Toolkit is installed?

<details>
<summary>Answer</summary>

No. It reports driver compatibility.

</details>

### 4. What is VRAM?

<details>
<summary>Answer</summary>

Memory used by the GPU for data and computation.

</details>

### 5. Does every Docker container automatically have GPU access?

<details>
<summary>Answer</summary>

No. GPU access must be configured and requested appropriately.

</details>

### 6. What does the N-Body sample validate?

<details>
<summary>Answer</summary>

Actual CUDA computation in a container, not definitive comparative performance.

</details>

### 7. What does nvidia.com/gpu: 1 mean?

<details>
<summary>Answer</summary>

One advertised GPU resource unit, not one GiB of VRAM.

</details>

### 8. What does a device plugin do?

<details>
<summary>Answer</summary>

Advertises devices to kubelet and participates in their allocation.

</details>

### 9. An AI app reports CUDA unavailable. What do you check?

<details>
<summary>Answer</summary>

Host hardware, driver, runtime, GPU allocation and framework build.

</details>

### 10. Can an RTX 3050 demonstrate MIG?

<details>
<summary>Answer</summary>

No. MIG requires supported hardware.

</details>
