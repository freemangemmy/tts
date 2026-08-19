#!/bin/bash
# 一键汇报本机 TTS 相关状态：GPU / 推理进程 / Hermes provider 配置 / IndexTTS 安装
echo "=== GPU ==="
nvidia-smi --query-gpu=name,driver_version,memory.used,memory.total,utilization.gpu,temperature.gpu --format=csv 2>/dev/null || echo "nvidia-smi 不可用"
echo
echo "=== TTS/推理进程 ==="
ps aux | grep -iE "webui|indextts|llama|comfy|ollama|piper|neutts" | grep -v grep || echo "无"
echo
echo "=== Hermes TTS provider（config.yaml tts 段）==="
grep -n -A 30 "^tts:" ~/.hermes/config.yaml 2>/dev/null | head -40 || echo "config.yaml 无 tts 段"
echo
echo "=== IndexTTS-2 安装状态 ==="
if [ -f /opt/index-tts/webui.py ]; then echo "代码: /opt/index-tts/ ✓"; else echo "代码: 未找到"; fi
if [ -f /opt/index-tts/checkpoints/IndexTeam/IndexTTS-2/gpt.pth ]; then
  echo "模型: 完整（gpt.pth 存在）"
  du -sh /opt/index-tts/checkpoints/ 2>/dev/null
else
  echo "模型: 缺失"
fi
if [ -f /root/.config/indextts/config.toml ]; then echo "配置: $(cat /root/.config/indextts/config.toml)"; else echo "配置: 无"; fi
ss -tlnp 2>/dev/null | grep -E "7860|8080" || echo "端口 7860/8080: 空闲（webui 未运行）"
