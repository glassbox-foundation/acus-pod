# ACUS Pod

Self-hosted personal health data pod. Own your data.

**Philosophy**: In the age of AI, your data matters more than AI itself. Take it back from the giants.

## What is ACUS Pod?

A Docker-based system that runs on your own server and collects your health data in one place:

- Sleep tracking (Fitbit, Garmin, Apple Health)
- Weight, blood pressure, heart rate, HRV, SpO2
- Daily activity and exercise
- Habit tracking
- Lab results
- Decision journal

No cloud. No subscription. Your server, your data.

## Quick Start

```bash
git clone https://github.com/glassbox-foundation/acus-pod.git
cd acus-pod
cp .env.example .env    # edit with your values
docker compose up -d
```

Open `http://localhost:8080` - done.

## Architecture

```
acus-pod/
├── dashboard/    # Web UI (FastAPI + Jinja2)
├── bot/          # Telegram bot for data input
├── collector/    # Data sync (Fitbit, Apple Health, CSV)
├── analyzer/     # Health alerts and reports
├── config/       # User configuration
├── init.sql      # Database schema (12 core tables)
└── docker-compose.yml
```

## AI Support (Optional)

ACUS Pod works without AI - rule-based alerts and analysis out of the box.

Want smarter insights? Set `AI_PROVIDER` in `.env`:

| Provider | Config |
|----------|--------|
| Claude | `AI_PROVIDER=claude` + `AI_API_KEY=sk-ant-...` |
| OpenAI | `AI_PROVIDER=openai` + `AI_API_KEY=sk-...` |
| Gemini | `AI_PROVIDER=gemini` + `AI_API_KEY=...` |
| Ollama (local) | `AI_PROVIDER=ollama` (requires 8GB+ RAM) |

## Requirements

- Docker + Docker Compose
- 1GB RAM, 10GB disk (minimum)
- Telegram bot token (via @BotFather)

## Status

**Early development** - building in public. Star the repo to follow progress.

## License

AGPL-3.0 - see [LICENSE](LICENSE).

Part of [Glassbox Foundation](https://glassbox.foundation).
