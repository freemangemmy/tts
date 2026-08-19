# IndexTTS-2 本机安装详情（2026-08-10 摸底）

## 结论
本机装过 IndexTTS-2，模型完整，venv 可用，torch 带 CUDA 12.4，配合 RTX 3060 可本地推理。
当前没有在运行（无 webui 进程、无 7860/8080 监听）。

## 路径清单
| 项 | 路径 |
|---|---|
| 代码（git 仓库） | `/opt/index-tts/` |
| 虚拟环境 | `/opt/index-tts/.venv/`（Python 3.11.15） |
| 已装包 | indextts 2.0.0（editable → /opt/index-tts）、torch 2.6.0+cu124、torchaudio 2.6.0+cu124、transformers 4.52.1 |
| 模型目录 | `/opt/index-tts/checkpoints/IndexTeam/IndexTTS-2/`（13GB） |
| 配置文件 | `/root/.config/indextts/config.toml`（内容: `model_dir = "/opt/index-tts/checkpoints/IndexTeam/IndexTTS-2"`） |
| openclaw 副本 | `/root/.openclaw/tools/index-tts/`（含 venv/ 和 models/IndexTTS-2/） |
| 参考提示词 | `/home/gemmt/ZeroTier/index-tts的安装提示词.txt` |

## 模型文件（checkpoints/IndexTeam/IndexTTS-2/）
- `gpt.pth` — 3.4GB（核心，3484663079 字节）
- `s2mel.pth` — 1.2GB（1202198223 字节）
- `qwen0.6bemo4-merge/` — 子目录
- `bpe.model`、`feat1.pt`、`feat2.pt`、`wav2vec2bert_stats.pt`、`config.yaml`、`configuration.json`
- 另在 `/root/.openclaw/tools/index-tts/models/IndexTTS-2/` 有一份约 4.5GB 副本（gpt.pth 3.4GB + s2mel.pth 1.2GB + qwen0.6bemo4-merge）

## 启动方式
- WebUI: `cd /opt/index-tts && .venv/bin/python webui.py`（默认 Gradio 7860 端口）
- CLI: `/opt/index-tts/indextts/cli_v2.py`（命令行合成）
- 检查是否在跑: `ss -tlnp | grep -E "7860|8080"` + `ps aux | grep -iE "webui|indextts"`

## 硬件前提
- 本机 RTX 3060 8GB / 驱动 580.159.03 / CUDA 13.0 —— IndexTTS-2 权重合计约 4.6GB，8GB 显存可容纳
- torch 2.6.0+cu124 已编译 CUDA 支持

## 与 Hermes TTS provider 的关系
IndexTTS-2 是独立于 Hermes text_to_speech 工具链（config.yaml tts 段）的本地引擎。
Hermes 侧的本地 TTS 是 neutts（GGUF CPU）和 piper。IndexTTS-2 是更高质量的本地中文克隆选项，
但要手动起服务/命令行合成，未接入 Hermes provider。
