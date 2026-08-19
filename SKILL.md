---
name: tts
description: 本机 TTS（文本转语音）总览与操作 — Hermes 已配置的云端/本地 provider（edge/elevenlabs/openai/gemini/xai/mistral/neutts/piper）与本地引擎 IndexTTS-2 的路径、启动、合成方法。回答"有哪些 tts 模型 / 本机有没有 X"类问题的工作流入口。
---

# TTS（本机文本转语音）

## 快速判断（用户问话 → 动作）
- "tts模型有那些" → 读 `~/.hermes/config.yaml` 的 `tts:` 段（当前第 317 行起），列 provider 清单，别展开业界综述
- "本机有没有 <引擎名>" → `find / -maxdepth 4 -iname "*<name>*"`（重点 /opt、/root/.openclaw/tools、/root/.config、~/.cache/huggingface/hub），再确认 venv/模型/配置是否完整
- "显卡/GPU 工作进度" → 先 `nvidia-smi`（实时占用+进程表），再 `ps aux | grep -iE "llama|torch|webui|comfy|ollama"` 查推理进程，最后回 session 历史补上下文

## Hermes 配置的 TTS provider（~/.hermes/config.yaml tts 段）
默认 provider: edge

| provider | 模型/音色 | 类型 |
|---|---|---|
| edge | en-US-AriaNeural（可换任意 Edge 音色；中文 XiaoxiaoNeural/YunxiNeural/YunyangNeural） | 云端免费 |
| elevenlabs | eleven_multilingual_v2, voice pNInz6obpgDQGcFmaJgB | 云，多语言/克隆 |
| openai | gpt-4o-mini-tts, alloy | 云 |
| gemini | gemini-2.5-flash-preview-tts, Kore | 云 |
| xai | voice_id eve, 24kHz/128kbps | 云 |
| mistral | voxtral-mini-tts-2603, voice c69964a6-ab8b-4f8a-9465-ec0925096ec8 | 云 |
| neutts | neuphonic/neutts-air-q4-gguf, device cpu | 本地 GGUF（离线） |
| piper | en_US-lessac-medium | 本地（离线） |

坑：
- MiniMax 曾用过（TTS 上限 10000 字符），但当前 config.yaml 和 .env 已无 —— 要用需重新配 API key
- 云端 6 个要联网+API key；neutts/piper 离线可跑
- neutts `ref_audio` 为空 → 目前只能标准合成，不能音色克隆；配 ref_audio+ref_text 后才能克隆

## 本地引擎 IndexTTS-2（本机已装，未运行）
完整路径/文件详情见 `references/indextts-2.md`
- 代码: `/opt/index-tts/`（git 仓库，webui.py 入口，.venv Python 3.11.15，indextts 2.0.0，torch 2.6.0+cu124）
- 模型: `/opt/index-tts/checkpoints/IndexTeam/IndexTTS-2/`（13GB：gpt.pth 3.4GB + s2mel.pth 1.2GB + qwen0.6bemo4-merge）
- 配置: `/root/.config/indextts/config.toml`（model_dir 指向模型）
- 另一副本: `/root/.openclaw/tools/index-tts/models/IndexTTS-2/`（openclaw tools 目录，4.5GB 关键权重）
- 启动: `python /opt/index-tts/webui.py`（默认 7860 端口）；或 `cli_v2.py` 命令行合成
- 检查是否在跑: `ss -tlnp | grep 7860` + `ps aux | grep webui`

## GPU 前提（本机）
- RTX 3060 8GB，驱动 580.159.03，CUDA 13.0 —— IndexTTS-2 可本地 GPU 推理
- 8GB 放不下 Qwen3.6-35B GGUF（Q3 16G 档 14.28GB 起步）→ 那种模型归 192.168.192.66（小美那台）

## 状态脚本
`scripts/tts-status.sh` — 一键汇报 GPU / TTS 进程 / provider 配置 / IndexTTS 安装状态
