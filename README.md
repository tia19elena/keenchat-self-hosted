# KeenChat — Lightweight Self-Hosted AI Live Chat & 2-Way Telegram Support (Go + Flutter)

> **Stop paying $89+/mo per seat for Intercom or provisioning 4GB+ RAM servers just to run Chatwoot.**
> KeenChat compiles down to a lightweight **Go + PostgreSQL** backend (~80 MB RAM) with a 1-line Shadow-DOM chat widget and native **2-Way Telegram reply bridge**.

🌐 **Official Website & Live Pricing**: [https://keenchat.kitspry.com/](https://keenchat.kitspry.com/)
📦 **Self-Hosted Pro Full Source Kit ($149 One-Time Buyout)**: [Get Instant Access](https://keenchat.kitspry.com/go/buy?plan=pro&lang=en)
📖 **Comparisons**: [vs. Intercom](https://keenchat.kitspry.com/intercom-self-hosted-alternative/) · [vs. Chatwoot](https://keenchat.kitspry.com/chatwoot-lightweight-go-alternative/) · [2-Way Telegram Widget](https://keenchat.kitspry.com/telegram-two-way-live-chat-widget/)

---

## Why KeenChat?

| Feature | Intercom | Chatwoot (Self-Hosted) | **KeenChat (Go + Flutter)** |
| :--- | :--- | :--- | :--- |
| **Server RAM Footprint** | Cloud only | 4 GB – 8 GB (Ruby/Sidekiq/Redis) | **~80 MB (Single Go Binary)** |
| **Pricing Model** | $39–$139 / seat / mo | Free OSS / Paid Enterprise | **$79–$149 One-Time License** |
| **2-Way Telegram Replies** | No | Complex setup | **Built-in Bot & Forum Topics** |
| **Knowledge-Grounded AI** | $0.99 / resolution | External add-on | **Bring Your Own API Key (~$0.001/chat)** |
| **White-Label Branding** | Paid tier | Enterprise tier | **100% Full White-Label (Pro Kit)** |

## Core Capabilities

- **24/7 AI Reception**: Grounded in your FAQ & product docs with streaming responses and automatic human handoff when confidence drops.
- **2-Way Telegram Bridge**: Receive visitor chats in Telegram Topics and reply straight from your phone without opening a dashboard.
- **1-Line Multi-Language Embed**: Lightweight Shadow-DOM script for any HTML site, Shopify, WordPress, WooCommerce, H5, or mobile WebView.
- **Multi-Tenant Architecture**: Built-in super-admin & isolated tenant workspaces with OpenAPI keys and signed visitor identity tokens.

## Quickstart (Docker Compose — 5 Minutes)

```bash
cp .env.example .env
# Edit .env with your domain and optional OpenAI-compatible API key / Telegram Bot Token
docker compose up -d --build
```

Then embed the 1-line chat widget into any website:

```html
<script defer
  src="https://your-domain.com/widget.js"
  data-endpoint="https://your-domain.com"
  data-inbox-key="YOUR_INBOX_KEY"></script>
```

## Editions

- **Lite Edition (This Repository)**: Core Go live-chat server + basic embeddable widget for evaluation and personal use.
- **[Self-Hosted Pro + Full Source ($149 One-Time)](https://keenchat.kitspry.com/#pricing)**: Complete unencrypted Go + Flutter + TypeScript source code, AI RAG + Agent Copilot (summarize/translate), 100% white-label branding, multi-tenant platform admin, and unlimited domains/seats.

## Contact

Pre-sales & commercial licensing: `hello@kitspry.com`
