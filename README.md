<div align="center">

<img src="app/assets/favicon.svg" width="56" height="56" alt="Browser Session Autohealer">

# Browser Session Autohealer

<sub>ARCHIVEBOX</sub>

### Keep all your browser sessions logged-in, unblocked, and captcha-free.

#### Uses AI to fill 2FA codes, dismiss banners & popups, and create re-usable scripts that fix problems.

[![Status: alpha](https://img.shields.io/badge/status-alpha-aa1e55?style=flat-square)](#try-it)
[![Checks and recovery](https://img.shields.io/badge/handles-checking_%2B_healing-334155?style=flat-square)](#from-blocked-to-unblocked)
[![Seven browser adapters](https://img.shields.io/badge/integrations-7_adapters-334155?style=flat-square)](#leader-election-allows-the-same-session-to-be-forked--re-used-by-many-jobs-at-once)
[![Seven browser adapters](https://img.shields.io/badge/browsers-7_providers-334155?style=flat-square)](#leader-election-allows-the-same-session-to-be-forked--re-used-by-many-jobs-at-once)

[Why it exists](#why-browser-sessions-need-maintenance) · [Screenshots](#ensure-browser-sessions-are-warm-and-ready-for-use-across-any-provider) · [Session history](#leader-election-allows-the-same-session-to-be-forked--re-used-by-many-jobs-at-once) · [Get started](#try-it)

<table>
<tr>
<th width="50%" align="left">🔌 Integrations</th>
<th width="50%" align="left">🌐 Browser providers</th>
</tr>
<tr>
<td valign="top">
<ul>
<li><img src="https://www.google.com/s2/favicons?domain=1password.com&amp;sz=64" width="30" height="30" alt="1Password" align="absmiddle"> Autofill credentials from <a href="https://1password.com"><strong>1Password</strong></a></li>
<li><img src="docs/images/integrations/email.svg" width="30" height="30" alt="Email" align="absmiddle"> Fill codes &amp; login links sent to <strong>email</strong></li>
<li><img src="https://www.google.com/s2/favicons?domain=voice.google.com&amp;sz=64" width="30" height="30" alt="Google Voice" align="absmiddle"> <img src="docs/images/integrations/messages.svg" width="30" height="30" alt="Messages" align="absmiddle"> Autofill 2FA from <strong>SMS / iMessage</strong></li>
<li><img src="https://www.google.com/s2/favicons?domain=browser-use.com&amp;sz=64" width="30" height="30" alt="browser-use" align="absmiddle"> <img src="https://www.google.com/s2/favicons?domain=browserbase.com&amp;sz=64" width="30" height="30" alt="Stagehand by Browserbase" align="absmiddle"> Fix novel problems with AI using <a href="https://browser-use.com"><strong>browser-use</strong></a> &amp; <a href="https://www.stagehand.dev"><strong>Stagehand</strong></a></li>
<li>Saves re-usable scripts so that costs stay low and LLMs are only called when things break</li>
</ul>
</td>
<td valign="top">
<ul>
<li><img src="https://www.google.com/s2/favicons?domain=chromium.org&amp;sz=64" width="30" height="30" alt="Chromium" align="absmiddle"> <a href="https://www.chromium.org">Any Chrome-based browsers</a></li>
<li><a href="https://browserbase.com"><img src="https://www.google.com/s2/favicons?domain=browserbase.com&amp;sz=64" width="30" height="30" alt="" align="absmiddle"> Browserbase</a></li>
<li><a href="https://browser-use.com"><img src="https://www.google.com/s2/favicons?domain=browser-use.com&amp;sz=64" width="30" height="30" alt="" align="absmiddle"> Browser Use Cloud</a></li>
<li><a href="https://kernel.sh"><img src="https://www.google.com/s2/favicons?domain=kernel.sh&amp;sz=64" width="30" height="30" alt="" align="absmiddle"> Kernel</a></li>
<li><a href="https://anchorbrowser.io"><img src="https://www.google.com/s2/favicons?domain=anchorbrowser.io&amp;sz=64" width="30" height="30" alt="" align="absmiddle"> Anchor Browser</a></li>
<li><a href="https://browserless.io"><img src="https://www.google.com/s2/favicons?domain=browserless.io&amp;sz=64" width="30" height="30" alt="" align="absmiddle"> Browserless</a></li>
</ul>
</td>
</tr>
</table>

</div>

<img width="100%" alt="Many browser providers all logged into accounts and able to access content." src="https://github.com/user-attachments/assets/6f275900-d768-49af-8fed-f103f52bd215" />

## Why browser sessions break

| Common blockers | We handle it all |
| :--- | :--- |
| 🔑 **“Please sign in”** | Expired sessions, new-device challenges, the wrong account selected |
| 📬 **“Check your inbox”** | Email links, SMS codes, authenticator prompts, OTPs |
| 🍪 **“Accept cookies”** | Consent banners covering the content you came for |
| ✨ **“Meet our new feature”** | Product tours, newsletter popups, subscription offers |
| ⏳ **“Try again later”** | Rate limits, CAPTCHAs, access restrictions |

Scraping at scale often involves dealing with tricky situations including login links sent to an email, captchas, SMS codes, and annoying promotional and cookie consent banners.

You also have to religiously track your browser fingerprint and IP addresses used and keep them in sync with the right cookies to make sure your accounts don't get rate-limited, shadow-banned, or blocked altogether.

This app sits alongside your scraping tool of choice (anything that uses a chrome-based browser, including ArchiveBox, Webrecorder, playwright, and more), and handles monitoring+fixing your browser profiles and sessions so they are warm and ready to use at all times.

It keeps known-good browser fingerprints in sync with their cookies, LocalStorage, IndexedDB, and more. It also handles auto-fixing logged-out sessions by using AI to fill passwords and auth codes from 1Password, SMS, email, and captcha solving providers (via MCP). As the built-in agent (opencode) learns how to check & fix each site over time, it saves re-usable automation scripts (with `browser-use` & `stagehand`) for every fix so the next time, no LLM or token spend is needed when that situation is encountered.


## Leader election allows sessions to be forked & re-used by parallel jobs

The same known-good session can be "checked out" by many jobs at once, and the last one to finish succesfully becomes the "leader" for future jobs using that account. This ensures that cookie expiration times gets bumped correctly, and that activity looks like a normal human browsing on a few devices at once.

![Real horizontal lineage: Local and Browserbase sessions fork from the same persona and return successful checkpoints to the canonical track](docs/images/lineage-providers.png)

- **Standard Chrome browser profiles** can be used by ArchiveBox, Playwright, Puppeteer, Browserbase, browser-use, and tons of other tools
- **API Adapters** allow the same sessions & fingerprints to be synced across local Chrome, Browserbase, Kernel, Anchor Browser, Browserless, and many other providers
- **Leader election** keeps the healthiest session across recent tasks ready to be re-used for upcoming tasks
- **Powerful observability** keeps you aware of status & spend across all profiles, providers, tasks, and LLM sessions
- **Point-in-time snapshots** allow you to instantly revert sessions to known good states, compare what changed, and track down issues easily
- **Import & export tools** allow you to sync fingerprints & cookies from your normal browser and use them for automation at scale.


## Monitors health and autofixes issues before they break your workflows

```mermaid
flowchart LR
    A[Check access] --> B{Content available?}
    B -->|Yes| C[Save working session]
    B -->|No| D[Run recovery task]
    D --> E[Check again]
    E -->|Passed| C
    E -->|Still blocked| F[Notify a human]
    C --> G[Ready for use]
    style C fill:#e3f3ed,stroke:#16836b,color:#145c49
    style D fill:#f8e9ef,stroke:#aa1e55,color:#881844
    style F fill:#fff2d9,stroke:#b78126,color:#785318
```

- **Screenshots** quickly reveal any browser automation obstruction encountered
- **Dashboards** let you monitor for issues accross differents sites, tasks, accounts, or browser providers
- **Describe checks and fixes in plain English** and the built-in AI agent will convert them to re-usable scripts + autoheal them when they break
- **Audit logs** record failures, recovery attempts, task results, and sync events over time

![Browser Session Autohealer showing real LinkedIn, Hacker News, and X accounts, with screenshot evidence and Local and Browserbase results](docs/images/accounts.png)

## From blocked to unblocked

<table>
<tr>
<th width="50%">① Access blocked</th>
<th width="50%">② Unblocked</th>
</tr>
<tr>
<td><a href="docs/images/x-blocked.png"><img src="docs/images/x-blocked.png" alt="Real X session 80: login attempt blocked; access not confirmed" width="100%"></a></td>
<td><a href="docs/images/x-verified.png"><img src="docs/images/x-verified.png" alt="Real X session 82: ArchiveBoxApp selected and readable timeline confirmed on Browserbase" width="100%"></a></td>
</tr>
<tr>
<td>X limited the login attempt from a new IP, so the agent stopped and the failed session was discarded.</td>
<td>Agent clicked required verification link sent via email, then logged in again and verified content is visible.</td>
</tr>
</table>

- **Versioned tasks** keep prompts, scripts, revisions, runs, and evidence together for both checks and fixes.
- **Recovery rules** connect recognized failures to an appropriate fix and a follow-up check.
- **Credential placeholders** let scoped integrations supply values to browser tools, with best-effort redaction before model calls.
- **Browser and agent visibility** includes live views, screenshot timelines, and embedded OpenCode conversations.

## Try it

**Early alpha · self-hosted**

Requires **uv · Docker · Node.js · OpenCode · an OpenAI API key**.

```bash
cp -n .env.example .env
# Set OPENAI_API_KEY in .env before running bootstrap.
uv sync
npm ci
uv run python bin/bootstrap.py
uv run plain server --bind 127.0.0.1:8421 --workers 1
```

Open **[localhost:8421](http://127.0.0.1:8421)**. In another terminal:

```bash
uv run plain accounts worker
```

[Setup, credentials & configuration →](docs/development.md#run-locally)

## Integrations & setup

Configure connections in **Integrations**, then choose which personas, sites, and checks may use them.

- **1Password** — Fill saved usernames, passwords, and authenticator codes. Requires a 1Password account, the desktop app and CLI, an unlocked vault, and CLI integration enabled in the app.
- **Email (IMAP)** — Fill emailed verification codes and follow sign-in links without marking messages read. Requires an IMAP-enabled mailbox, its password or app password saved in 1Password, and a mail server that supplies trusted DKIM results; select the expected sender, recipient, and subject.
- **iMessage / SMS on Mac** — Fill verification codes from Messages. Requires a Mac signed into Messages, the `imsg` CLI with Full Disk Access, and iPhone text-message forwarding for SMS; select the conversation and allowed senders.
- **Google Voice (experimental)** — Retrieve SMS verification codes. Requires a Google Voice account, the Google Voice MCP bridge, and a dedicated signed-in browser. Authenticated message compatibility still needs verification.
- **Cloaked** — Create email aliases and phone numbers for new personas and retrieve their verification messages. Requires a Cloaked account with the needed email/phone features; open the dedicated connection browser from Integrations and sign in, using a configured local host browser.
- **2Captcha** — Automatically solve CAPTCHAs in supported browsers. Requires a funded 2Captcha account and API key. Enable it explicitly for cloud providers, which leave 2Captcha off by default; generic CDP connections are unsupported. See [provider-specific setup](docs/providers.md#2captcha).
- **OpenCode, browser-use & Stagehand** — Check access and help recover sessions from plain-English instructions. Requires OpenCode, the project dependencies, and an OpenAI API key with available credit, as described above.
- **Browser providers** — Reuse sessions in local Chrome, Browserbase, Browser Use Cloud, Kernel, Anchor Browser, Browserless, or an existing compatible browser. Local use requires Chrome or Docker; cloud use requires the provider's account and API key (plus a project ID for Browserbase); existing browsers need a reachable CDP endpoint. See [browser setup](docs/providers.md).

Use this only for legitimate purposes please. Personal data archiving, legal evidence collection, digital library stuff, personal AI agent you're driving, etc.

Nothing in this tool will help you post from multiple bot accounts, it's only designed for passive capture from existing accounts you own and take accountability for, and it's deliberately not performance optimized for handling large numbers of accounts.

ALL ArchiveBox tools and plugins are strictly read-only. Don't make the internet suck for everyone.

---

[Development](docs/development.md) · [Architecture](docs/architecture.md) · [Recovery](docs/login-recovery.md) · [Browser providers](docs/providers.md) · [Session API & IPs](docs/sessions.md) · [Screenshot sources](docs/images/README.md)
