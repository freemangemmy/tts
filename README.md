# TTS · 本机文本转语音

> 本机 TTS（文本转语音）总览与操作 — 云端/本地 provider 全配置

## 项目简介

tts 技能汇总了 Hermes 已配置的全部 TTS provider（edge/elevenlabs/openai/gemini/xai/mistral/neutts/piper）与本地引擎 IndexTTS-2 的使用方法，是"把这段文字转语音"类请求的快速决策指南。

## 快速判断（用户问话 → 动作）

| 用户需求 | 动作 |
|----------|------|
| 普通文字转语音 | edge / openai 等云端 provider |
| 高质量合成 | ElevenLabs / 本地 IndexTTS-2 |
| 本地离线 | IndexTTS-2（`python /opt/index-tts/webui.py`，默认 7860 端口） |

## 项目结构

```
tts/
├── SKILL.md                    # 主技能定义
├── scripts/
│   └── tts-status.sh           # TTS 状态检查脚本
└── references/
    └── indextts-2.md           # 本地 IndexTTS-2 引擎说明
```

## 安装

```bash
cp -r tts ~/.hermes/skills/media/
```

## License

MIT
