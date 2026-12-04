# MARKETING MASTER CONTEXT — AnyOnlineTools

> **Last Updated (Asia/Kolkata):** `2026-12-03T20:15:00+05:30`  
> **Primary Website:** `https://anyonlinetools.com/`  
> **Public Brand Name:** `AnyOnlineTools`  
> **Internal Repository:** `https://github.com/rajeshrajpoot152/anyonlinetools` *(do not assume repo slug is the public brand; public brand is verified as `AnyOnlineTools`)*  
> **Purpose of This Document:** Single-source marketing, SEO, analytics, and brand intelligence file enabling AI agents (OpenAI Codex, Antigravity, or others) to plan, analyze, and execute accurate marketing workflows without re-reading the application source code.

---

## 1. Executive Brand & Project Summary

### 1.1 Identity & Positioning
- **Public Brand:** **AnyOnlineTools** (`anyonlinetools.com`)
- **Tagline (`lib/site-config.ts`):** *"Free, Fast & 100% Private In-Browser Online Utilities"*
- **Hero Positioning (`components/HomePageContent.tsx`):** *"Fast, Free & Private Online Utilities — 100% Free · Private In-Browser Tools · Zero Data Collection"*
- **Official Support Email:** `hello@anyonlinetools.com`
- **Parent / Attribution Relationship:**
  - Website footer (`components/Footer.tsx`) displays: *"Powered by GrowAutoAI"* linking to `https://growautoai.com`.
  - Support/donation link (`lib/site-config.ts`): `https://buymeacoffee.com/rajeshrshif`.
  - **Verification Note:** Formal corporate ownership or legal parent-subsidiary status between GrowAutoAI and AnyOnlineTools is **not explicitly defined** in legal pages (`about`, `privacy`, `terms`) beyond the `"Powered by GrowAutoAI"` footer credit.

### 1.2 Architecture & Core Value Proposition
- **Technology Stack:** Next.js 14 (`output: 'export'` static site export), React 18, TypeScript, Tailwind CSS, Progressive Web App (`manifest.json` + `/sw.js`), Apache `.htaccess` routing/compression/security headers.
- **100% Client-Side Execution:** Every live tool runs locally in browser RAM using native JavaScript, HTML5 Canvas, Web Audio API, Fullscreen API, Screen Wake Lock API, and Clipboard/Web Share APIs. Zero user text, screenshots, or audio inputs are uploaded to servers.
- **Zero Friction:** No account registration, no email verification, no daily task caps, no watermarks, no forced captchas.
- **Global Multilingual Reach:** Supports **26 locales** (`en` at root `/`, plus 25 localized prefixes: `es`, `pt`, `id`, `ar` [RTL], `fr`, `de`, `ja`, `ru`, `tr`, `vi`, `th`, `it`, `ko`, `pl`, `nl`, `sv`, `zh-cn`, `zh-tw`, `bg`, `ca`, `el`, `hi`, `ms`, `uk`, `sw`).

### 1.3 Business Model, Pricing & Verified Limitations
- **Pricing (`app/pricing/page.tsx`, `components/PricingContent.tsx`):** **$0 Free Forever** across all tiers (Personal & Students, Developers & Creators, Teams & Enterprise) with commercial usage rights explicitly granted in `app/terms/page.tsx`.
- **Monetization Infrastructure Present in Code:**
  1. **Google AdSense (`lib/site-config.ts`, `app/layout.tsx`, `components/layouts/ToolLayout.tsx`):** Conditional script & CLS-protected bottom ad slot (`data-slot="ad-tool-bottom"`) gated by `NEXT_PUBLIC_ADSENSE_PUB_ID` (currently defaults to `''` / inactive unless configured in production environment) and Google Consent Mode v2 (`components/ui/CookieConsent.tsx`).
  2. **Buy Me a Coffee (`components/ui/FloatingCoffee.tsx`, `Footer.tsx`, `ContactForm.tsx`):** Voluntary creator support via `https://buymeacoffee.com/rajeshrshif`.
- **Verified Technical & Product Limitations:**
  - **Browser RAM / Clipboard Bounds:** `TextRepeater` caps repetitions at `100,000` in code and truncates the on-screen preview above `25,000` characters to keep the UI responsive; mobile OS clipboard limits (~1–4 MB) are handled via `.txt` file download.
  - **Blank Text Grid Limit:** `BlankText` caps 2D spacing generator at `500` spaces/line × `500` lines.
  - **Character-Limit Discrepancy (Free Fire Pet Mode):** `lib/tools.json` FAQ states Free Fire Pet nicknames have an `8-character` limit, while `components/tools/FreeFireNicknameStyle.tsx` sets `PET` mode limit to `12` characters. Marketing copy should check game rules or note both carefully without overpromising.
  - **Hardware Boundaries:** `SpeakerCleaner` cannot fix physically blown/torn speaker coils (only water droplets, lint/dust, or muffled membranes) and requires device media volume at 100% with Bluetooth disconnected. `DeadPixelTest` flasher can only help recover stuck/lazy sub-pixels, not permanently dead transistors, and displays a photosensitive epilepsy safety confirmation before flashing.
  - **Screen Capture Browser Support:** `BlurText` screen capture relies on `navigator.mediaDevices.getDisplayMedia` (primarily desktop browsers).
  - **Contact Form Backend Dependency:** `app/contact/ContactForm.tsx` posts to `/api/contact/` or `/api/contact.php` (requires production SMTP environment variables from `.env.example`).

---

## 2. Live Tools Inventory (7 Verified Live Utilities)

> **CRITICAL ACCURACY RULE:** Only the **7 tools** below exist in both `lib/tools.json` and `components/tools/registry.ts`. Never promote unbuilt tools (e.g., PDF tools, JSON Formatter, Word Counter, QR Generator) as live.

| # | Tool Name | Canonical English URL | Category | Badge | Core Mechanism & Key Features | Primary Target Audience |
|---|---|---|---|---|---|---|
| 1 | **Text Repeater** | `https://anyonlinetools.com/text-repeater/` | Text Utilities | `Trending` | In-memory array string repeater (1 to 100,000 repeats; FAQ highlights 10,000+), 8 separator modes (newline, space, comma, period, semicolon, dash, none, custom), double spacing, sequential line numbering, 4 geometric layouts (`Straight`, `45° Stair`, `Waves`, `Diamond`), 1-tap emoji bar, 8 viral presets (e.g., 100x Love, 100x Sorry, 108x Likhita Japa, 1000x Fire), live Word/Char/Line/RAM stats, simulated WhatsApp chat preview, copy, WhatsApp share, `.txt` download. | Social messaging users (WhatsApp/Telegram), Gen Z, QA/software engineers (stress-testing inputs), UI/UX designers (dummy text). |
| 2 | **Blur Text** | `https://anyonlinetools.com/blur-text/` | Text Utilities | `Trending` | Dual-studio tool: **(1) Text Blur & Spoilers:** Gaussian blur slider, solid `█` censor blocks, deterministic symbol scramble, click-to-reveal spoiler, blur direction controls, custom text/bg colors & font size, 1-click copy for CSS `filter: blur()`, CSS-Tricks `text-shadow` fallback, React Native `<Text>` snippet, Discord `\|\|...\|\|` & Reddit `>!...!<` spoiler syntax, PNG export. **(2) Screenshot & Image Privacy Redactor:** `Ctrl+V` clipboard paste, file upload, native screen capture (`getDisplayMedia`), sample CRM support ticket demo, rectangle/circle masks, Gaussian Blur, 8-bit Pixelate Mosaic, 100% opaque Solid Black Censor, Spotlight/Invert mode, split before/after compare, undo (`Ctrl+Z`), automatic EXIF/GPS metadata stripping via HTML5 Canvas PNG export. | SaaS support/QA teams, developers, social media sharers (WhatsApp/Reddit/X), e-commerce buyers/unboxers (hiding shipping labels), anyone needing quick redaction without Photoshop. |
| 3 | **Stylish Text Generator** | `https://anyonlinetools.com/stylish-text-generator/` | Text Utilities | `Trending` | Real-time Unicode character-point mapper generating dozens/100+ styles across categories (Cursive/Script, Gothic/Old English, Bold Sans/Serif, Double-Struck, Small Caps, Bubble/Circled, Squared, Monospace, Vaporwave/Fullwidth, Superscript, Upside-Down, Strikethrough/Underline, Glitch, Cute & Bio, Gaming). Includes live style search, Universal Safe compatibility filter (avoids `[?]` tofu boxes), font-size preview slider (12px–36px), Free Fire wings/crowns, Facebook VIP Bio barcode presets, `localStorage` Favorites tab, WhatsApp share, and `.txt` export. | Instagram/TikTok/Facebook profile stylers, WhatsApp/Discord users, mobile gamers (Free Fire, BGMI, PUBG). |
| 4 | **Blank Text Generator** | `https://anyonlinetools.com/blank-text/` | Text Utilities | `Trending` | Invisible Unicode generator & analyzer: 1-click presets for **Braille Pattern Blank (`U+2800`)** (WhatsApp/IG/TikTok), **Hangul Filler (`U+3164`)** (Free Fire/PUBG/Discord/Roblox), **Halfwidth Hangul Filler (`U+FFA0`)** (duplicate-name bypass), **Zero Width Space (`U+200B`)**, and **Non-Breaking Space (`U+00A0`)**; 1D/2D space×line multiplier (up to 500×500), **Gamer Name Space Swapper** (replaces ASCII spaces with `U+3164`), Empty Message Tester sandbox, 1-tap WhatsApp & Telegram send, 25-entry Unicode Whitespace Directory table, and **Zero-Width Detector & Cleaner** tab that highlights and strips hidden invisible characters. | WhatsApp/Telegram prank & blank-message senders, Instagram/TikTok bio formatters, Free Fire/PUBG/Roblox/Discord players, QA engineers & security-aware writers checking hidden ZWSP watermarks. |
| 5 | **Free Fire Nickname Style** | `https://anyonlinetools.com/free-fire-nickname-style/` | Text Utilities | `Viral Gaming` | Battle-royale nickname studio with **4 game modes & live character counters** (`Free Fire Player` 12-char limit, `FF Guild/Clan` 12-char, `BGMI/PUBG` 14-char, `FF Pet` 12-char in UI / 8-char noted in FAQ) plus **390 Diamonds Safe Guard warning** if over limit; clickable 33-symbol palette (`꧁`, `꧂`, `亗`, `×͜×`, `Ⓥ`, etc.), 1-tap `U+3164` invisible clan space insertion, Unicode font style cards, **Bio & Signature Hex Color Builder** (`[b][c][FFFF00]Ⓥ` etc. with 8 color presets and live preview), Top Curated Viral FF Names tab (Raistar, Boss, V-Badge, Mafia, Duo), and Dedicated Invisible Space tab. | Garena Free Fire / Free Fire MAX players, BGMI & PUBG Mobile players, gaming clans/guilds, YouTube/TikTok gaming creators. |
| 6 | **Speaker Cleaner** | `https://anyonlinetools.com/speaker-cleaner/` | Audio Utilities | `Trending` | Pure **Web Audio API** synthesizer (uncompressed 0 LUFS oscillators + `BiquadFilterNode` + `AnalyserNode` live waveform visualizer + mobile haptic vibration). **6 modes:** `Water Ejection` (165 Hz resonance with 155–175 Hz micro-cavitation sweep & rhythmic piston pulsing), `Dust Agitation Sweep` (150–1,200 Hz triangle sweep), `AirPods & Wireless Earbuds` (65–741 Hz gentle sine sweep), `Muffled / Low Volume Fix` (250–3,800 Hz sawtooth harmonic sweep), `Rattle & Buzz Finder` (20–250 Hz sub-bass sweep), and `Manual Tone Generator` (adjustable Hz + sine/square/triangle/sawtooth + 13 frequency presets from 40 Hz to 20 kHz). Includes output routing (`bottom`, `top` highpass, `both`, `earbuds`, `watch`, `laptop`), countdown timer (30s–300s/continuous), pre-clean checklist, and **Left / Center / Right Stereo Balance & Polarity Diagnostic**. | Smartphone owners (iPhone, Android) after water/rain/shower exposure, AirPods/earbuds & smartwatch owners, users fixing muffled/dusty speakers or checking stereo balance. |
| 7 | **Dead Pixel & Black Screen Test** | `https://anyonlinetools.com/dead-pixel-test/` | Display Utilities | `Trending` | Fullscreen **HTML5 Screen/Canvas diagnostic suite** using Fullscreen API + Screen Wake Lock API + 2s auto-hide cursor. **Features:** 16 diagnostic swatches (`#000000` Pure Black, `#FFFFFF` Pure White, Pure R/G/B/Y/C/M, 5% OLED Gray `#0D0D0D`, dark/mid/light grays, custom HEX), 4 Black Screen presets (Pure Black, 2% Near-Black, 5% OLED Gray, 10% Dark Gray), pattern modes (`solid`, `gradient`, `checkerboard`, `subpixel`), auto-cycle timer, keyboard/touch swipe navigation, live hardware telemetry (physical resolution, viewport, DPR, color depth, aspect ratio — explicitly excludes refresh rate), **2-Click Defect Identifier** (dead vs. stuck vs. hot pixel), **6-Point Inspection Checklist**, **Draggable & Resizable Stuck Pixel Flasher** (TV static / RGB strobe / rainbow at 10–100 FPS with R/G/B/W/K channel toggles and epilepsy safety notice), and **ISO 13406-2 Warranty Defect Report Generator** with policy notes for Dell, Apple, Samsung, LG, ASUS, Lenovo, HP, Acer. | PC monitor, laptop, smartphone, tablet, and OLED TV buyers (new unboxing or used marketplace checks), gamers/creators inspecting IPS backlight bleed or OLED banding, users attempting stuck-pixel recovery or filing RMA claims. |

---

## 3. Public Pages, URL Architecture & Technical SEO Audit

### 3.1 Verified Public URL Inventory (220 Indexable URLs in Sitemaps)

- **Master Sitemap Index:** `https://anyonlinetools.com/sitemap.xml` (`lastmod` `2026-12-01` in current export)
  1. `sitemap-main.xml` — **13 URLs:**
     - Homepage: `https://anyonlinetools.com/` (Priority `1.0`, `daily`, 27 `hreflang` tags)
     - `/all-tools/`, `/about/`, `/contact/`, `/privacy/`, `/terms/`, `/cookies/`, `/education/`, `/business/`, `/guide/`, `/pricing/`, `/features/`, `/developers/` (Priority `0.5`, `monthly`, English-only canonicals)
  2. `sitemap-tools.xml` — **7 URLs:**
     - `https://anyonlinetools.com/<slug>/` for all 7 live tools (Priority `0.9`, `weekly`, 27 `hreflang` tags each)
  3. `sitemap-locales.xml` — **200 URLs:**
     - 25 localized homepages: `https://anyonlinetools.com/<locale>/` (Priority `0.8`, `daily`)
     - 175 localized tool pages (7 tools × 25 non-English locales): `https://anyonlinetools.com/<locale>/<slug>/` (Priority `0.8`, `weekly`)
- **Non-Sitemap Support Endpoints:**
  - `https://anyonlinetools.com/robots.txt` (Full crawl access for Googlebot, Bingbot, YandexBot, Applebot, DuckDuckBot, Baiduspider, Slurp; disallows `/api/`)
  - `https://anyonlinetools.com/llms.txt` (AI/LLM discovery index listing all 7 live tools + contact/legal links)
  - `https://anyonlinetools.com/manifest.json` (PWA manifest with 7 shortcuts)
  - `https://anyonlinetools.com/2041783fe58c5bb915a3888993313b49.txt` (IndexNow key file for Bing & Yandex)

### 3.2 Canonicalization & Redirect Rules (`.htaccess` + Next.js)
- Enforces `https://` and strips `www.` via 301 redirect.
- Enforces trailing slashes (`/`) and strips `.html`.
- `/en/` → 301 to `/`; `/en/<slug>/` → 301 to `/<slug>/`.
- `/<locale>/<legal-or-hub-slug>/` → 301 to `/<legal-or-hub-slug>/` (English-only compliance for `/about/`, `/privacy/`, `/terms/`, `/contact/`, `/cookies/`, `/education/`, `/business/`, `/guide/`, `/pricing/`, `/features/`, `/developers/`, `/all-tools/`).
- Nested duplicate tool URLs like `/<slug>/<slug>/` return 404.
- `isToolTranslated()` prevents untranslated locales from self-canonicalizing (currently all 7 tools have 25 non-English translations verified in `sitemap-tools.xml`).

### 3.3 Page-Wise SEO Metadata, Keywords & Search Intent

| Page / Route | Current Title (`metadata` / `tools.json`) | Primary Keywords / Topics | Search Intent |
|---|---|---|---|
| `/` (Homepage) | `AnyOnlineTools – 100% Free, Fast & Private Online Utilities \| No Upload` | `online tools`, `free online tools`, `100% client-side`, `no upload`, `zero server data` *(Note: metadata also lists unbuilt tools — see SEO Gaps)* | Navigational / Broad Utility Discovery |
| `/text-repeater/` | `Text Repeater Online – Repeat Text & Emojis 10,000 Times Free` | `text repeater`, `repeat text`, `word repeater`, `emoji multiplier`, `repeat text 1000 times`, `hi 1000 times copy and paste` | Transactional / Immediate Tool Use |
| `/blur-text/` | `Blurred Text Generator & Screenshot Text Redactor – Free Online Tool` | `blur text`, `blur text in image`, `blurred text generator`, `how to blur text`, `css blur text`, `spoiler text generator`, `blur text copy paste` | Transactional + How-To |
| `/stylish-text-generator/` | `Stylish Text Generator (𝓬𝓸𝓹𝔂 & 𝓹𝓪𝓼𝓽𝓮) – 100+ Fancy Fonts` | `stylish text generator`, `fancy text generator`, `stylish font copy and paste`, `cool font generator`, `stylish text whatsapp`, `stylish text for free fire` | Transactional / Copy-Paste |
| `/blank-text/` | `Blank Text Generator ( ㅤ ) Invisible Character Copy Paste` | `blank text`, `blank text copy paste`, `invisible character`, `empty space`, `blank text copy whatsapp`, `invisible name for free fire`, `zero width space`, `hangul filler copy paste` | Transactional / Copy-Paste |
| `/free-fire-nickname-style/` | `Free Fire Nickname Style (2026) – 100+ Stylish Names & V-Badge` | `free fire nickname style`, `ff nickname style`, `free fire stylish name`, `free fire pet name style 8 characters`, `rastar name style`, `free fire name change` | Transactional / Gaming Niche |
| `/speaker-cleaner/` | `Speaker Cleaner – Eject Water & Dust from Phone Speakers Online` | `speaker cleaner`, `clean phone speaker`, `fix my speaker`, `water eject tone`, `water eject sound`, `eject water from speaker`, `phone speaker muffled` | Urgent Problem-Solving / Transactional |
| `/dead-pixel-test/` | `Dead Pixel Test & Black Screen Checker – Online Screen Test` | `dead pixel test`, `black screen test`, `stuck pixel fixer`, `check dead pixel`, `pure black screen`, `backlight bleed test`, `oled black test`, `hot pixel test` | Diagnostic / Hardware QA |
| `/all-tools/` | `All Online Tools & Utilities Directory — AnyOnlineTools` | Master directory, category filtering, client-side utilities | Navigational |
| `/pricing/` | `Transparent Pricing: $0 Free Forever — AnyOnlineTools` | Free forever utilities, zero signup, enterprise/student $0 comparison | Commercial Trust / Comparison |
| `/features/` | `Core Platform Features & Capabilities — AnyOnlineTools` | Client-side processing, PWA offline mode, zero-upload privacy | Informational / Trust |
| `/privacy/`, `/terms/`, `/cookies/` | Privacy & Security Policy / Terms / Cookie Transparency | Zero-upload guarantee, zero AI training warranty, GDPR/CCPA/COPPA/FERPA | Trust / E-E-A-T / Compliance |
| `/about/`, `/contact/` | About AnyOnlineTools / Contact Us | Brand story, mission, support (`hello@anyonlinetools.com`) | Brand / E-E-A-T |
| `/business/`, `/education/`, `/guide/`, `/developers/` | Enterprise / Education / Document Guide / Developers | **CAUTION:** Currently heavily reference unbuilt tools (see Section 3.4) | Informational / Hub (Needs Alignment) |

### 3.4 Main SEO Opportunities, Internal Linking & Content Gaps (Code-Verified)

1. **Metadata & Content Alignment Opportunity (High Priority):**
   - `app/layout.tsx`, `app/page.tsx`, `lib/i18n-seo.ts`, `app/all-tools/page.tsx`, and `public/og-image.png` mention unbuilt tools (`word counter`, `json formatter`, `qr code generator`, `password generator`, `short words finder`, `PDF Tools`, `merge/compress/convert documents`). Aligning metadata and `og-image.png` with the 7 live tools (`speaker cleaner`, `dead pixel test`, `black screen test`, `text repeater`, `blur text`, `blank text`, `stylish text`, `free fire nickname`) will improve relevance and CTR.
2. **Hub Pages Tool-Grid Gaps (`/business/`, `/education/`, `/guide/`, `/developers/`):**
   - `/business/` filters `TOOLS` for slugs like `json-formatter`, `base64-converter`, `text-diff-checker`, `percentage-calculator` — rendering empty grids for Engineering and Legal sections, and only `blur-text` in HR.
   - `/education/` filters for `word-counter`, `percentage-calculator`, `qr-code-generator`, etc. — leaving STEM empty and only 1–2 tools in Writing/Visual.
   - `/guide/` is a 24-card manual exclusively for unbuilt PDF/document workflows (merge, split, compress, sign, PDF/A) with no guides for the 7 live tools.
   - **Marketing Implication:** Do **not** drive paid, social, or SEO campaigns to `/business/`, `/education/`, `/guide/`, or `/developers/` until their content matches live utilities. Focus all promotion on `/`, `/all-tools/`, and the 7 live tool URLs (`/<slug>/` and `/<locale>/<slug>/`).
3. **High-Intent Educational & Long-Tail Content Gaps:**
   - Currently there is no `/blog/`, `/learn/`, or `/guides/` hub dedicated to the 7 live tools. Valuable informational queries reside only in FAQ accordions:
     - *Display Diagnostics:* "Dead pixel vs. stuck pixel vs. hot pixel", "How to test IPS backlight bleed & OLED 5% gray uniformity", "ISO 13406-2 warranty claim checklist by brand (Dell, Apple, LG, Samsung, ASUS)".
     - *Audio Diagnostics:* "Why 165 Hz sine waves eject water better than compressed YouTube videos", "Rice vs. hair dryer vs. acoustic ejection", "How to clean AirPods & test stereo Left/Right balance".
     - *Privacy & Redaction:* "Why iPhone/iOS translucent black highlighter leaks hidden text", "How HTML5 Canvas export strips EXIF & GPS metadata from screenshots", "How to detect hidden zero-width tracking characters (`U+200B`) in AI/copied text".
     - *Gaming & Social Formatting:* "How Hangul Filler (`U+3164`) vs. Halfwidth (`U+FFA0`) vs. Braille Blank (`U+2800`) works", "How to avoid wasting 390 Diamonds on truncated Free Fire nicknames".
4. **Search Engine Verification & Indexing Parity:**
   - Google (`A5CtIWLQRTS2DfG41pBxyk1xqCK3LMJugHzpv5QSbo8`) and Yandex (`47d74a38517cd742`) verification tags are hardcoded in `lib/site-config.ts`.
   - Bing verification (`bingSiteVerification`) relies on `NEXT_PUBLIC_BING_VERIFICATION` env var (`''` default in code). IndexNow (`2041783fe58c5bb915a3888993313b49`) is configured for Bing/Yandex instant submission.
5. **Internal Linking Map:**
   - Homepage (`/`) links to all 7 live tools + `/all-tools`, `/developers`, `/features`, `/pricing`, `/guide`, `/about`, `/contact`, and all 25 localized homepages.
   - `ToolLayout` + `ToolPageRenderer` link each tool back to `/`, `/all-tools/`, and **4 related tools** (same-category first, then cross-category).
   - `TextRepeater.tsx` cross-links directly to `StylishTextGenerator` (`openStylish`).
   - Empty-state/fallback categories (`developer`, `security`, `calculator`) appear as filter tabs on `/` and `/all-tools/` even though they currently return 0 tools — another UX gap to note when directing traffic.

---

## 4. Brand, Visual & Copywriting Guidelines

### 4.1 Verified Color Palette
| Token / Usage | Hex / Class | Source |
|---|---|---|
| **Primary Brand / CTA Blue** | `#2563EB` (`blue-600`) | `app/layout.tsx` (`themeColor`), `public/manifest.json`, primary buttons/tabs |
| **Brand Blue (Tailwind Config)** | `#1B63CD` (`brand.blue`) | `tailwind.config.js` |
| **Brand Dark Blue** | `#14456C` (`brand.darkblue`) | `tailwind.config.js` |
| **Brand Green** | `#1B8C1D` (`brand.green`) | `tailwind.config.js` |
| **Privacy / Verified Emerald** | `#10B981` (`emerald-500`) / `#059669` (`emerald-600`) | `ToolLayout.tsx`, `AboutPage`, `PrivacyPage` |
| **Light Surface Background** | `#F8FAFC` (`slate-50`) / `#FFFFFF` | `app/layout.tsx`, cards |
| **Dark Mode Surface** | `#0B1120` (PWA `background_color`) / `#020617` (`slate-950`) | `public/manifest.json`, `app/layout.tsx` |
| **Support CTA Yellow** | `#FFDD00` (hover `#FFEA47`) | `components/ui/FloatingCoffee.tsx` |

### 4.2 Visual & Logo Assets (`public/`)
- `/logo.png` — Light-mode horizontal logo: 3D blue-to-cyan letter **"A"** wrapped by a blue-to-green infinity loop, white wrench cutout inside the right leg, green 4-point sparkle star at top-right, wordmark **"AnyOnline"** (dark navy) + **"Tools"** (bright blue).
- `/logo-dark.png` — Dark-mode horizontal logo (same icon mark; `"AnyOnline"` in off-white + `"Tools"` in bright blue).
- `/og-image.png` — 1200×630 Open Graph preview image *(Note: displays planned categories like PDF Tools & Image Tools alongside Text/Developer Tools — recommend refreshing to highlight live tools + 26 languages)*.
- `/icon.svg`, `/icon-192.png`, `/icon-512.png`, `/maskable-icon.png`, `/apple-touch-icon.png`, `/favicon.ico`.
- **Typography:** System/Tailwind `font-sans` across UI; custom display font `Urban Jungle` (`/fonts/UrbanJungleDEMO.otf`, `.font-urban-jungle`) used exclusively for the Free Fire Nickname Style tool heading.

### 4.3 Brand Voice & Copy Rules
- **Tone:** Direct, practical, privacy-first, zero-fluff, technically credible (explicitly bans generic AI filler words in `scripts/verify-ai-quality.js` such as *"unlock the power"*, *"seamless/seamlessly"*, *"elevate"*, *"delve"*, *"in today's digital landscape"*, *"robust"*, *"supercharge"*).
- **Consistent Brand Spelling:** Always `AnyOnlineTools` (PascalCase, single word) and `https://anyonlinetools.com/`.
- **Core Proof Points (Verified):**
  - 100% client-side in-browser execution (`0 Bytes` uploaded to servers).
  - `$0` free forever, no login/signup, no watermarks, no daily usage caps.
  - Installable offline PWA.
  - 26 global languages supported.

---

## 5. Social Media Marketing Intelligence

> **Initial Setup Policy:** No monthly social media campaign is generated in this setup. Below is the verified platform map and evergreen content blueprint connected strictly to live URLs.

### 5.1 Official Profile Audit (`lib/site-config.ts` & `components/Footer.tsx`)
- **Configured & Linked in Footer/Schema:**
  - GitHub: `https://github.com/rajeshrajpoot152/anyonlinetools`
  - LinkedIn: `https://www.linkedin.com/company/anyonlinetools/`
  - Pinterest: `https://www.pinterest.com/anyonlinetools/`
  - Facebook: `https://www.facebook.com/Anyonlinetools/`
  - Dev.to: `https://dev.to/anyonlinetools`
  - Medium: `https://medium.com/@anyonlinetools`
  - Reddit: `https://www.reddit.com/user/anyonlinetools/`
  - Quora: `https://www.quora.com/profile/AnyOnlineTools`
  - Product Hunt: `https://www.producthunt.com/@anyonlinetools`
  - Trustpilot: `https://www.trustpilot.com/review/anyonlinetools.com`
  - Buy Me a Coffee: `https://buymeacoffee.com/rajeshrshif`
- **Not Yet Configured / Unverified Handles (`SiteConfig` keys empty):**
  - **X (Twitter)** (`twitter`), **Instagram** (`instagram`), **YouTube** (`youtube`), **TikTok** (`tiktok`), **WhatsApp Channel** (`whatsapp`). *(Verify/create official handles before scheduling automation on these channels.)*

### 5.2 Platform Selection & Content Mapping (Connected to Actual Live Pages)

| Platform | Audience Fit for Current 7 Tools | Priority | Best Content Formats | Live Tools & Target URLs |
|---|---|---|---|---|
| **YouTube** (Shorts + How-To) | **Very High** — Hardware diagnostics (wet phone speaker, dead pixel/OLED screen test) and Free Fire/WhatsApp tricks perform strongly in search & Shorts. | Tier 1 | 30–60s Shorts demos ("165 Hz Water Eject Test", "Pure Black OLED Bleed Check", "390-Diamond FF Name Check"); 2–4 min walkthroughs. | `/speaker-cleaner/`, `/dead-pixel-test/`, `/free-fire-nickname-style/`, `/blur-text/`, `/blank-text/` |
| **Instagram** (Reels & Carousels) | **Very High** — Gen Z, mobile gamers, IG bio styling, WhatsApp tricks, privacy screenshot tips. | Tier 1 | Before/after Reels ("iPhone Highlighter vs. Solid Redact", "Water Eject Drop Test"); 5-slide Carousels ("5 IG Bio Formatting Tricks with `U+2800`"). | `/stylish-text-generator/`, `/blank-text/`, `/blur-text/`, `/speaker-cleaner/`, `/free-fire-nickname-style/` |
| **TikTok** | **Very High** — Viral utility demos (water eject droplets moving, dead pixel unboxing check, invisible TikTok bio spacing, Free Fire nicknames). | Tier 1 | 15–45s POV/visual proof videos (no account needed, instant browser link). | `/speaker-cleaner/`, `/dead-pixel-test/`, `/blank-text/`, `/free-fire-nickname-style/`, `/text-repeater/` |
| **Pinterest** *(Profile Live)* | **High** — Evergreen search traffic for infographics, aesthetic font charts, screen check checklists, privacy guides. | Tier 1 | Vertical 1000×1500 Idea Pins & Infographics ("6-Point New Monitor Check", "Why Never Use Rice for Wet Phones", "Aesthetic IG Bio Fonts"). | `/dead-pixel-test/`, `/speaker-cleaner/`, `/stylish-text-generator/`, `/blank-text/`, `/blur-text/` |
| **Facebook** *(Profile Live)* | **High** — Free Fire gaming groups, WhatsApp tips communities, VIP bio barcode users, regional language audiences (HI, ES, PT, ID, AR). | Tier 1 | Short native demo clips, VIP bio templates, multilingual tool posts (`/<locale>/<slug>/`). | `/free-fire-nickname-style/`, `/stylish-text-generator/`, `/text-repeater/`, `/blank-text/`, `/speaker-cleaner/` |
| **Reddit** *(Profile Live)* | **Medium-High (Strict Anti-Spam)** — Hardware/monitor subreddits (`r/Monitors`, `r/OLED_Gaming`, `r/buildapc`), privacy/QA, tech support. | Tier 2 | Value-first problem-solving comments & technical breakdowns (only share link when genuinely answering a user's question; obey subreddit self-promo rules). | `/dead-pixel-test/`, `/speaker-cleaner/`, `/blur-text/`, `/blank-text/` |
| **Quora** *(Profile Live)* | **Medium-High** — High-intent Q&A ("How to fix stuck pixel?", "How to remove water from phone speaker without rice?", "How to copy invisible space?", "Why black marker redaction can be reversed"). | Tier 2 | Detailed factual answers citing technical mechanism (165 Hz resonance, HTML5 Canvas EXIF stripping, `U+3164` Unicode category) + natural source link. | `/speaker-cleaner/`, `/dead-pixel-test/`, `/blur-text/`, `/blank-text/`, `/free-fire-nickname-style/` |
| **Dev.to** *(Profile Live)* | **Medium-High** — Frontend engineers, privacy builders, Next.js/Web API developers. | Tier 2 | Deep-dive engineering articles: Web Audio API 0-LUFS sine synthesis, HTML5 Canvas pixel redaction & EXIF stripping, zero-width Unicode (`U+200B`) detection, Screen Wake Lock + Fullscreen diagnostics. | `/blur-text/`, `/speaker-cleaner/`, `/dead-pixel-test/`, `/blank-text/` |
| **Medium** *(Profile Live)* | **Medium** — Privacy advocates, productivity writers, digital safety readers. | Tier 2 | Long-form problem/solution guides ("Stop Uploading Screenshots to Random Cloud Sites", "The Hidden Privacy Risks of iOS Highlighter & EXIF GPS Tags"). | `/blur-text/`, `/dead-pixel-test/`, `/speaker-cleaner/`, `/` |
| **X (Twitter)** *(Handle Unverified)* | **Medium** — Tech/build-in-public community, indie hackers, SaaS support teams, quick viral demos. | Tier 2 | Side-by-side comparison threads, GIF/video demos of screenshot redaction & OLED black test, build-in-public updates. | `/blur-text/`, `/dead-pixel-test/`, `/speaker-cleaner/`, `/` |
| **LinkedIn** *(Profile Live)* | **Low-Medium (Niche)** — Engineering, QA, SaaS support, IT/security awareness. | Tier 3 | Privacy-by-design posts for support/QA teams (redacting PII/session tokens in Jira/GitHub bug screenshots locally without cloud uploads). | `/blur-text/`, `/dead-pixel-test/`, `/` |

### 5.3 Evergreen Content Ideas Connected to Live Pages
1. **Monitor & Phone Unboxing Inspection Checklist** → `https://anyonlinetools.com/dead-pixel-test/` (6-point check, Pure `#000000` backlight bleed test, 5% OLED gray uniformity, ISO 13406-2 warranty report).
2. **Wet Phone Speaker Emergency Guide (No Rice, No Hair Dryer)** → `https://anyonlinetools.com/speaker-cleaner/` (Why 165 Hz pure Web Audio sine waves outperform compressed YouTube videos + AirPods mode + L/R stereo test).
3. **Why Translucent Black Highlighter Fails on Screenshots (And How to Truly Redact PII)** → `https://anyonlinetools.com/blur-text/` (Solid opaque pixel destruction + automatic EXIF/GPS stripping + `Ctrl+V` paste).
4. **Hidden Zero-Width Characters (`U+200B`) in Copied Text & AI Watermarks** → `https://anyonlinetools.com/blank-text/` (Show the Detector & Cleaner tab + legitimate uses of `U+2800` & `U+3164` for WhatsApp/IG/gaming).
5. **Save 390 Diamonds: Free Fire 12-Character Nickname & V-Badge Guide** → `https://anyonlinetools.com/free-fire-nickname-style/` (Live 12-char guard, `U+3164` clan spacing, hex signature builder).
6. **100+ Unicode Fonts Without Font Files (Universal Safe Mode)** → `https://anyonlinetools.com/stylish-text-generator/` (Why `[?]` tofu boxes happen and how Universal Safe toggle prevents them).
7. **Stress-Testing Forms & Creating Patterned WhatsApp Messages Locally** → `https://anyonlinetools.com/text-repeater/` (Geometric Stair/Waves/Diamond layouts + QA long-string testing + `.txt` export).

---

## 6. Search Performance Data & Reporting Status

- **Search data:** Store Google Search Console, Bing Webmaster Tools, and Yandex Webmaster exports in `marketing-data/YYYY-MM-DD/` using the date received in Asia/Kolkata. Keep original filenames. The two supplied exports for `anyonlinetools.com` are in `marketing-data/2026-12-03/`.
- **Project context:** Read the latest available copy of this file in the dated folders under `marketing-data/` for website updates and brand context. Use the latest available exports for the requested property and check the actual reporting periods before comparing months. Keep each platform's metrics attributed to its source and identify any data gaps.
- **Monthly content plans:** Use the current website context and available search data to plan content for the channel requested. Include proposed dates in Asia/Kolkata, post copy, and relevant website links. Schedule posts when requested and the destination account is accessible.


### Owner's ongoing marketing workflow

- **Pinterest brand assets:** Use the original icon and main logo supplied in the project root (logo.png and any-logo.png). Keep their artwork and proportions intact.

- The owner shares new search performance exports as they become available from Google Search Console, Bing Webmaster Tools, or Yandex Webmaster. Read the latest available master context in the dated folders each time. The owner only needs to share new exports and any newly available master context.
- Use one `YYYY-MM-DD` folder per receipt date under `marketing-data/`. Keep each delivery together and preserve original export filenames and contents. Use the latest available master context when a delivery contains only exports. If a filename already exists, check whether it is the same export before making any changes.
- For each new export, identify its platform, website property, reporting period, and available metrics from the file and surrounding context. Use compatible prior exports for comparisons when available. Carry forward the owner's relevant corrections and workflow preferences in this master context.
- When the owner requests a monthly plan for Pinterest or another channel, use the current website context and relevant exports to choose topics, landing pages, post copy, and a publishing calendar in Asia/Kolkata. Schedule posts when the owner asks and the destination account is accessible.
- The existing exports reference `anyonlinetools.com`. The owner also supplied `https://anyonlinetool.com/` as their website. Verify which property applies before using metrics or choosing links when the domain is unclear.

---

## 7. Verified vs. Unverified Information Registry

| Category | Verified from Codebase | Unverified / Static UI Claims / Gaps (Do Not Cite as Proven Fact) |
|---|---|---|
| **Brand & Domain** | `AnyOnlineTools`, `https://anyonlinetools.com/`, `hello@anyonlinetools.com` | Legal entity name, physical address, founding date, and team headcount are not specified. |
| **Parent Company** | Footer credit: `"Powered by GrowAutoAI"` (`https://growautoai.com`) | Whether GrowAutoAI is a formal parent company vs. tech/agency credit is unverified. |
| **Live Tools** | 7 live tools in `lib/tools.json` + `components/tools/registry.ts` (`text-repeater`, `blur-text`, `stylish-text-generator`, `blank-text`, `free-fire-nickname-style`, `speaker-cleaner`, `dead-pixel-test`) | Unbuilt tools referenced on `/business/`, `/education/`, `/guide/`, `/developers/`, `app/layout.tsx`, `app/page.tsx`, `lib/i18n-seo.ts`, and `public/og-image.png` (PDF tools, JSON Formatter, Word Counter, QR Generator, Base64, Hash, Calculator, etc.) are **NOT live**. |
| **Social Ratings & User Volume** | `ToolFeedback.tsx` saves user Yes/No votes only to browser `localStorage` | Hardcoded UI strings `"4.9 / 5 (1,200+ global votes)"`, `"hundreds of thousands of users"` (`PricingContent.tsx`), and `"help millions of people"` (`AboutPage`) are unverified marketing copy—not backed by live telemetry. |
| **Technical Performance Claims** | Client-side execution in RAM/Canvas/Web Audio/PWA; 26-locale routing; 220 sitemap URLs | Unverified benchmarks in UI/FAQ copy: `"0ms"`, `"< 0.1s"`, `"300% greater water ejection force than YouTube"`, `"60%+ of stuck sub-pixels respond"`, `"Tested on Chromium 129+, WebKit 18+ & Firefox"`, `"Up to 85% size reduction"`. |
| **Search & Analytics Data** | GA4 ID `G-7KNQ1EE3RG`, GSC token, Yandex token, IndexNow key present in `lib/site-config.ts` | Actual traffic, impressions, clicks, CTR, rankings, and AdSense revenue are **missing** until exports are ingested into `marketing-data/`. `NEXT_PUBLIC_BING_VERIFICATION` & `NEXT_PUBLIC_ADSENSE_PUB_ID` default to empty in source. |
| **Social Media Channels** | 11 official profile URLs present in `lib/site-config.ts` & `Footer.tsx` | Official X/Twitter, Instagram, YouTube, TikTok, and WhatsApp Channel URLs are not populated in `siteConfig.socialLinks`. |
| **Game Limit Minor Conflict** | `FreeFireNicknameStyle.tsx` uses `12` chars for `PET` mode | `lib/tools.json` FAQ states `8 characters` for Free Fire Pet nicknames. |
