## 离线内网部署（Docker，一次构建，多处离线运行）

目标：在“有网络”的机器上把运行所需的依赖与 `models/` 里的 **0.6B** 权重打进 Docker 镜像；随后把镜像导出到“完全无网络”的 Linux 服务器上直接运行；运行时不再联网下载任何新模型。

### 1. 在有网络的机器上构建并导出镜像

在项目根目录执行（建议先确认已安装 Docker 并能正常 `docker build`）：

```powershell
./docker_offline/build_and_export.ps1 "qwen3-tts-offline:0.6b-cu128" "qwen3-tts-offline_0.6b_cu128.tar"
```

会生成一个 `qwen3-tts-offline_0.6b_cu128.tar` 文件，用于拷贝到内网服务器。

### 2. 拷贝镜像到无网络 Linux 服务器

把 tar 文件上传到服务器任意目录，然后在服务器上运行：

```bash
chmod +x ./docker_offline/load_and_run.sh
./docker_offline/load_and_run.sh ./qwen3-tts-offline_0.6b_cu128.tar "qwen3-tts-offline:0.6b-cu128" "qwen3-tts-offline" 8000
```

运行成功后访问：
`http://localhost:8000`

### 3. 说明与限制

1. 镜像内已包含：
   - `qwen-tts` 运行依赖（通过 `pip install .` 安装）
   - CUDA 版 PyTorch（cu128）
   - 系统音频工具 `sox/ffmpeg`
   - `models/` 中的 0.6B 权重
2. 运行时已设置 HuggingFace 离线策略（`HF_HUB_OFFLINE=1`、`TRANSFORMERS_OFFLINE=1`），并且 `qwen-tts-demo` 使用镜像内的本地模型路径，因此不会联网拉取新权重。
3. 为了降低构建失败概率，本方案默认不安装 `flash-attn`（启动命令里也强制 `--no-flash-attn`），推理速度可能比启用 flash-attn 略慢，但功能可用、部署更稳。

