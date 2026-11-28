<div align="center">
  <img src="./icon.svg" alt="Relay Logo" width="84" height="84" />
  <h1>Relay</h1>
  <p>Minimalist, private multi-model AI chat client built as a Progressive Web App (PWA).</p>
</div>
# Relay

Minimalist, private multi-model AI chat client built as a Progressive Web App (PWA) for mobile and desktop.

**Live Demo:** [bytwine.github.io/RILEY-](https://github.io)

## Features

- **Multi-Model Support:** Switch seamlessly between **Gemini**, **Claude**, **GPT**, and **DeepSeek** from a single clean interface.
- **Privacy-First (BYOK):** Bring Your Own Key — all API keys and endpoints are stored strictly locally in your browser (`localStorage`), never hardcoded or sent to third-party servers.
- **PWA & Mobile Ready:** Installable on Android and iOS home screens (`manifest.json` + Service Worker) with full offline UI caching.
- **Clean Minimalist UI:** Distraction-free dark mode inspired by modern native apps, with full Markdown rendering and one-click code block copying.
- **Chat History & Sync:** Local conversation history management with optional Supabase integration (`supabase.sql`).

## Tech Stack

- Vanilla HTML5, CSS3, JavaScript (ES6+)
- Progressive Web App (Web App Manifest + Service Worker)
- REST API integrations (Google AI Studio / Azure AI Foundry)

## Quick Start

1. Open [bytwine.github.io/RILEY-](https://github.io) (or run locally via Live Server).
2. Click the **Settings (⚙️)** icon in the app.
3. Paste your API key(s) (Google Gemini / Azure AI Foundry) and start chatting.

---

*Crafted by [@bytwine](https://github.com) · **TwineLabs***
