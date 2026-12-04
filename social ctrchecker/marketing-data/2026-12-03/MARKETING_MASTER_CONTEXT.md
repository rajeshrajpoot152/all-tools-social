# MARKETING_MASTER_CONTEXT.md

> **Generated On**: `2026-12-03` (`Asia/Kolkata`, UTC+05:30)  
> **System Purpose**: Reusable Master Marketing, SEO, Search-Data & Social Media Intelligence Knowledge Base for AI Agents (OpenAI Codex, Antigravity, etc.).  
> **Verification Standard**: Every fact below was verified directly against the local codebase on `2026-12-03`. Unverified, missing, or conflicting items are explicitly marked.

---

## 1. Project & Public Brand Summary

| Attribute | Verified Value | Source / Evidence |
| :--- | :--- | :--- |
| **Public Brand Name** | **CTR Checker** | `lib/site-config.ts`, `app/layout.tsx`, `public/logo.png` |
| **Primary Public Website** | `https://ctrchecker.com` (trailing-slash canonicals: `https://ctrchecker.com/`) | `lib/site-config.ts`, `next.config.js`, `public/sitemap.xml` |
| **Brand Taglines** | - *"The Definitive Click-Through Rate (CTR) Intelligence & Real-Time Performance Analytics Platform."*<br>- *"Measure • Analyze • Grow"*<br>- *"Smarter Data. Better Decisions."*<br>- *"The Definitive Performance Marketing Metric Engine"* | `public/llms.txt`, `public/og-image.png`, `lib/i18n-seo.ts` |
| **Editorial / Research Attribution** | **CTR Checker Editorial Team** / **CTR Checker Performance Research Group** | `app/about/page.tsx`, `app/disclaimer/page.tsx`, `public/llms.txt` |
| **Parent / Technology Attribution** | Footer displays **"Powered by GrowAutoAI"** linking to `https://growautoai.com`. Donation widget uses Buy Me a Coffee ID `rajeshrshif`. **Legal corporate entity ownership & registration details are unverified** (not disclosed in `/about/`, `/terms/`, or `/disclaimer/`). | `components/Footer.tsx`, `components/BuyMeACoffee.tsx` |
| **Official Support & Legal Email** | `hello@ctrchecker.com` (Note: `public/llms.txt` lists `support@ctrchecker.com` — see Section 9 for discrepancy) | `lib/site-config.ts`, `app/layout.tsx`, `app/contact/ContactForm.tsx`, `app/disclaimer/page.tsx`, `lib/email-config.ts` |
| **Tech Stack & Hosting Model** | Next.js `14.2.14` + React `18.3.1` + TypeScript + Tailwind CSS (`output: 'export'` static HTML export with `.htaccess` clean URLs & PHP contact fallback `/api/contact.php`) | `package.json`, `next.config.js`, `.htaccess`, `app/contact/ContactForm.tsx` |
| **Analytics & Webmaster IDs** | - **GA4**: `G-W36DRC4N7F`<br>- **Google AdSense**: `ca-pub-4493435141784421` (`public/ads.txt` verified)<br>- **Yandex Verification**: `b9eb43aaa5a903d0`<br>- **IndexNow Key**: `c7f8a9e2d3b4c5e6f7a8b9c0d1e2f3a4`<br>- **Google Site Verification Meta**: `""` (empty in `lib/site-config.ts`; likely verified via DNS/GA4 or pending) | `lib/site-config.ts`, `public/ads.txt`, `public/c7f8a9e2d3b4c5e6f7a8b9c0d1e2f3a4.txt` |

### Project Purpose & Business Model
- **Purpose**: A zero-signup, 100% client-side (in-browser JavaScript/RAM) Click-Through Rate (CTR) calculation, cross-channel benchmarking, statistical significance testing, and media-buying pricing utility for digital marketers, media buyers, SEO analysts, email marketers, and video creators.
- **Business Model**:
  1. **Free Public Utility ($0.00)**: Explicitly 100% free with no subscription tiers, no paywalls, no account registration, and no daily usage quotas (`app/about/page.tsx`, Schema.org `Offer` price `0.00 USD`).
  2. **Display Advertising (Google AdSense)**: AdSense script (`ca-pub-4493435141784421`) is loaded in `app/layout.tsx` and authorized in `public/ads.txt`. Manual `<AdPlaceholder />` slots are currently disabled (`utils/showAds.ts` checks `NEXT_PUBLIC_SHOW_ADS === 'true'`, and `components/AdPlaceholder.tsx` returns `null`), indicating reliance on AdSense Auto Ads or staged ad activation.
  3. **Voluntary Reader Support**: Floating "Buy Me a Coffee" widget (`data-id="rajeshrshif"`) mounted globally in `app/layout.tsx`.
  4. **Zero-Blog / Pure Utility Strategy**: There is no `/blog/` directory. Instead, each tool page pairs an interactive above-the-fold calculator with ~500–1,000 words of embedded formulas, 2026 benchmark tables, optimization frameworks, and `FAQPage` schema.

### Verified Technical Capabilities & Product Limitations
- **Privacy Guarantee**: All calculator math and thumbnail image previews run 100% locally in the user's browser; no campaign figures or uploaded images are transmitted to any server (`app/privacy/page.tsx`). Only the `/contact/` form sends user-entered text to `/api/contact` (or `/api/contact.php` on static Apache/PHP hosts).
- **Persistence**: Calculations are not stored server-side. Users can inspect up to 10 recent entries on the homepage tool via `localStorage` (`ctr_history`), export CSVs on the Universal CTR Calculator, copy formatted result summaries across tools, or embed the widget via `<iframe>`. Feedback votes (`ToolFeedback`) and selected UI language (`ctrchecker_lang`) are saved locally in `localStorage`.
- **No Live Platform API Sync**: CTR Checker does **not** connect via OAuth/API to Google Ads, Google Search Console, YouTube Studio, Meta Ads Manager, TikTok Ads, LinkedIn Campaign Manager, or ESPs. All inputs are entered manually (or via quick presets).
- **Non-Affiliation**: Independent educational/simulation tool; not affiliated with Google, Alphabet, Meta, Facebook, Instagram, YouTube, TikTok/ByteDance, or Microsoft/LinkedIn (`app/disclaimer/page.tsx`).
- **PWA Status**: `public/manifest.json` provides installability and 4 app shortcuts, while `public/sw.js` and `app/layout.tsx` (`sw-cleanup`) currently unregister service workers and clear caches to ensure native network reliability (offline SW caching is intentionally inactive).

---

## 2. Live Public Pages, Tools & URL Inventory

`public/sitemap.xml` lists **45 indexable URLs** (plus 1 `noindex, follow` embed endpoint at `/embed/`).

### A. Core & Specialized Live Tools (15 Tools Total)

#### 1. Universal CTR Calculator & Hub — `https://ctrchecker.com/`
- **Component**: `components/CTRCheckerTool.tsx` inside `components/HomePageContent.tsx`
- **How It Works**:
  - **4 Calculation Modes**:
    1. `Solve CTR`: `(Clicks / Impressions) × 100`
    2. `Forecast Clicks`: `(Impressions × Target CTR) / 100`
    3. `Target Impressions`: `(Clicks / Target CTR) × 100`
    4. `A/B Split Test`: Two-proportion Z-test (`|Z| >= 1.96` for 95% confidence) with relative uplift %
  - **11 Channels**: Universal (`3.17%`), Google Search RSA (`3.17%`), Google Display (`0.46%`), YouTube Long-form (`4.50%`), YouTube Shorts (`6.20%`), Meta/Facebook Feed (`1.73%`), Instagram Stories & Reels (`1.25%`), TikTok In-Feed (`2.10%`), LinkedIn Sponsored (`0.65%`), Email (`2.60%`), SMS (`9.80%`).
  - **20 Industry Multipliers**: Scales channel baselines across 19 verticals (e.g., Legal `1.50x`, Travel `1.48x`, Dentists `1.45x`, B2B SaaS `0.85x`, Finance `0.82x`) + `All Industries (1.0x)`.
  - **Features**: Reactive 60fps SVG performance gauge (Underperforming / Average / Above Average / Unicorn), 1-tap presets, copy summary, CSV export, `<iframe>` embed modal, and local history drawer (`localStorage`, max 10 items).
- **Primary Audience**: All digital marketers, media buyers, SEO analysts, creators, agencies.

#### 2. YouTube CTR Checker — `https://ctrchecker.com/youtube-ctr-checker/`
- **Component**: `app/youtube-ctr-checker/YouTubeCTRTool.tsx`
- **How It Works**: Computes `(Views from Impressions / Total Impressions) × 100` across 4 YouTube traffic sources: Browse Features (`5.2%` median), Suggested Videos (`4.8%`), YouTube Search (`9.4%`), and Blended Channel Overall (`5.5%`). Includes 4 quick presets (*Browse Feed*, *Search Video*, *Suggested Up-Next*, *Viral Surge*), SVG gauge, and copyable summary.
- **Primary Audience**: YouTube creators, video strategists, channel managers.

#### 3. YouTube Thumbnail CTR & Safe-Zone Auditor — `https://ctrchecker.com/youtube-thumbnail-ctr-checker/`
- **Component**: `app/youtube-thumbnail-ctr-checker/ThumbnailAuditorTool.tsx`
- **How It Works**: Client-side `FileReader` image previewer supporting `16:9 Standard VOD` and `9:16 Shorts Canvas`, `160×90px` mobile compression view toggle, YouTube bottom-right timestamp danger-zone overlay, Rule-of-Thirds grid, and a 4-factor packaging checklist (human face, high contrast, safe-zone clearance, text hook word count) that outputs a `10–98` diagnostic score and tier verdict (`High CTR Potential 8%–14%`, `Solid 5%–8%`, `At-Risk <5%`).
- **Primary Audience**: YouTube creators, thumbnail designers, video editors.

#### 4. Google Ads CTR Checker — `https://ctrchecker.com/google-ads-ctr-checker/`
- **Component**: `app/google-ads-ctr-checker/GoogleAdsCTRTool.tsx`
- **How It Works**: Evaluates Search Network (RSA), Google Display Network (GDN), and Performance Max across 10 industry verticals (e.g., All Industries Search `6.11%` / Display `0.60%`, Arts `11.78%`, Travel `8.54%`, B2B Tech `4.22%`). Outputs CTR, SVG gauge rating, and inferred Quality Score tier (`QS 1–4` penalty, `QS 5–7` neutral, `QS 8–9` ~25%–50% CPC discount, `QS 10` max Ad Rank).
- **Primary Audience**: PPC specialists, Google Ads media buyers, SEM agencies.

#### 5. Organic SERP CTR Calculator — `https://ctrchecker.com/seo-ctr-calculator/`
- **Component**: `app/seo-ctr-calculator/SEOCTRTool.tsx`
- **How It Works**: Two sub-tools:
  1. **Organic SERP Position Click Forecaster**: Models Position 1–10 CTR decay curves (`27.6%` at #1 down to `2.2%` at #10), toggles for **AI Overview / Featured Snippet** (~30% organic CTR discount, e.g., `19.2%` at #1) and **Branded/Navigational Query** boost (`42.5%` at #1, `18.2%` at #2), forecasting monthly clicks and next-position uplift.
  2. **SERP Title Tag Pixel Length & Hook Grader**: Live Google snippet simulation checking character count (`/60`), estimated Arial pixel width (`~9.6px/char` vs `580px` cutoff), bracket hooks, numbers, and a `20–100` click hook score.
- **Primary Audience**: SEO specialists, content marketers, organic growth managers.

#### 6. Email CTR & CTOR Calculator — `https://ctrchecker.com/email-ctr-calculator/`
- **Component**: `app/email-ctr-calculator/EmailCTRTool.tsx`
- **How It Works**: Two sub-tools:
  1. **Metrics Calculator**: Computes Email CTR `(Clicks / Delivered) × 100` (vs `~2.50%` median) and Click-to-Open Rate CTOR `(Clicks / Opens) × 100` (vs `~11.0%` median) with validation guards.
  2. **Subject Line Clickability & Spam Scanner**: Checks smartphone `40–42` char inbox cutoff, scans against 14 spam trigger words (`free`, `guarantee`, `100%`, `urgent`, etc.), and outputs a `10–98` clickability score.
- **Primary Audience**: Email marketers, lifecycle/CRM managers, newsletter operators.

#### 7. Facebook & Meta Ads CTR Checker — `https://ctrchecker.com/facebook-ads-ctr-checker/`
- **Component**: `app/facebook-ads-ctr-checker/FacebookAdsCTRTool.tsx`
- **How It Works**: Evaluates Outbound Link Clicks / Impressions against 5 Meta placement medians: Facebook News Feed (`1.32%`), Instagram Reels (`1.48%`), Instagram Main Feed (`0.88%`), Instagram Stories (`0.68%`), and Meta Audience Network (`0.42%`). Includes **Ad Frequency fatigue detection** (triggers warning at `frequency >= 2.5`) and SVG gauge.
- **Primary Audience**: Paid social buyers, e-commerce/DTC marketers, Meta Ads agencies.

#### 8. TikTok Ads CTR Checker — `https://ctrchecker.com/tiktok-ads-ctr-checker/`
- **Component**: `app/tiktok-ads-ctr-checker/TikTokAdsCTRTool.tsx`
- **How It Works**: Calculates video ad CTR across 4 TikTok formats: Spark Ads (`2.14%` median), Standard In-Feed (`1.18%`), TopView (`3.82%`), and Pangle Audience Network (`0.76%`), with SVG performance gauge and creative hook diagnostics.
- **Primary Audience**: Short-form paid social buyers, DTC brands, TikTok creative strategists.

#### 9. LinkedIn B2B Ads CTR Checker — `https://ctrchecker.com/linkedin-ads-ctr-checker/`
- **Component**: `app/linkedin-ads-ctr-checker/LinkedInAdsCTRTool.tsx`
- **How It Works**: Benchmarks B2B Sponsored Content across 5 formats: Single Image (`0.50%`), Thought Leader Ad (`1.15%`), Video (`0.72%`), Carousel (`0.44%`), and Right Rail Text Ad (`0.035%`), paired with target seniority context (C-Suite/VP, Director, Manager, Broad).
- **Primary Audience**: B2B SaaS marketers, enterprise demand-generation teams, ABM specialists.

#### 10. A/B Split Test Statistical Significance Calculator — `https://ctrchecker.com/ctr-significance-calculator/`
- **Component**: `app/ctr-significance-calculator/SignificanceCalculatorTool.tsx`
- **How It Works**: Runs a **Two-Proportion Pooled Z-Test** comparing Control (A) vs Challenger (B) across `90%` (`Z=1.645`), `95%` (`Z=1.96`), and `99%` (`Z=2.576`) confidence levels. Outputs Variant A/B CTR, relative lift %, Z-score, approximate two-tailed p-value, and statistical winner declaration.
- **Primary Audience**: CRO specialists, performance marketers, growth analysts.

#### 11. CTR to CPC Inverse Pricing Engine — `https://ctrchecker.com/ctr-to-cpc-calculator/`
- **Component**: `app/ctr-to-cpc-calculator/CTRtoCPCTool.tsx`
- **How It Works**: Uses `CPC = CPM / (10 × CTR)` to quantify how lifting CTR from a baseline % to a target % lowers Cost-Per-Click, calculates extra clicks generated on the same monthly budget, and estimates monthly budget saved for equal click volume.
- **Primary Audience**: Paid media buyers, agency account managers, CMOs justifying creative testing ROI.

#### 12. CPM to CTR Converter — `https://ctrchecker.com/cpm-to-ctr-calculator/`
- **Component**: `app/cpm-to-ctr-calculator/CPMtoCTRTool.tsx`
- **How It Works**: Given Average CPM (`$`), Total Media Spend (`$`), and Total Clicks, derives Delivered Impressions `(Spend / CPM) × 1000`, Derived CTR `(Clicks / Impressions) × 100`, and Effective CPC (`Spend / Clicks`).
- **Primary Audience**: Programmatic media buyers, ad ops specialists, display/video buyers.

#### 13. Unified Spend, CPC, CPM & CTR Solver — `https://ctrchecker.com/cpc-cpm-ctr-calculator/`
- **Component**: `app/cpc-cpm-ctr-calculator/UnifiedAdsTool.tsx`
- **How It Works**: 3-mode omni-channel ad spend engine:
  1. *Solve CTR, CPC, CPM* from Spend, Impressions, Clicks.
  2. *Reverse Budget Planner* from Target Clicks, Target CTR, Estimated CPC -> Required Spend, Required Impressions, Implied CPM.
  3. *Media Plan Forecaster* from Budget, CPM, Expected CTR -> Projected Impressions, Projected Clicks, Effective CPC.
- **Primary Audience**: Media planners, performance marketers, agency strategists.

#### 14. Multi-Campaign Weighted CTR Calculator — `https://ctrchecker.com/weighted-ctr-calculator/`
- **Component**: `app/weighted-ctr-calculator/WeightedCTRTool.tsx`
- **How It Works**: Dynamic multi-row campaign table (`+ Add Campaign`) that calculates **True Pooled Weighted CTR** `(Sum of Clicks / Sum of Impressions) × 100` alongside **Flawed Simple Average CTR** (unweighted arithmetic mean of row CTRs) and exposes the exact skew/distortion delta (`+/- %`).
- **Primary Audience**: Marketing analysts, agencies, multi-channel reporting managers.

#### 15. Expected CTR & Quality Score Calculator — `https://ctrchecker.com/expected-ctr-calculator/`
- **Component**: `app/expected-ctr-calculator/ExpectedCTRTool.tsx`
- **How It Works**: Maps Google Ads Quality Score (`1–10`) across *Below Average* (`QS 1–4`, `+25%` to `+400%` CPC penalty), *Average* (`QS 5–7`, `0%` to `-28.6%`), and *Above Average* (`QS 8–10`, `-37.5%` to `-50%` discount) to compute Effective CPC, monthly spend vs optimal QS 10 spend, and monthly budget waste.
- **Primary Audience**: Google Ads specialists, PPC auditors, high-CPC vertical advertisers.

---

### B. Localized Homepage URLs (26 Total Languages)
Only the **homepage** is statically exported into language subdirectories (`app/[lang]/page.tsx`); all other pages translate UI strings dynamically in-browser via `usePersistedLang` + `/i18n-pages/<lang>.json`.

- **Default English**: `/` (`en`)
- **25 Localized Routes** (all in `public/sitemap.xml` with full bidirectional `hreflang` + `x-default`):
  `/es/` (Spanish), `/pt/` (Portuguese), `/id/` (Indonesian), `/ar/` (Arabic, RTL), `/fr/` (French), `/de/` (German), `/ja/` (Japanese), `/ru/` (Russian), `/tr/` (Turkish), `/vi/` (Vietnamese), `/th/` (Thai), `/it/` (Italian), `/ko/` (Korean), `/pl/` (Polish), `/nl/` (Dutch), `/sv/` (Swedish), `/zh/` (Simplified Chinese), `/zh-tw/` (Traditional Chinese), `/bg/` (Bulgarian), `/ca/` (Catalan), `/el/` (Greek), `/hi/` (Hindi), `/ms/` (Malay), `/uk/` (Ukrainian), `/sw/` (Swahili).

### C. Trust, Legal & Utility Pages
- `/about/` — Editorial standards, zero-telemetry philosophy, 2026 E-E-A-T research methodology (`#methodology` anchor).
- `/contact/` — Interactive contact form (`/api/contact` + `/api/contact.php`) + `hello@ctrchecker.com`.
- `/privacy/` — Zero-data-collection guarantee, GDPR notice, local-storage disclosure.
- `/terms/` — Terms of service, permitted use, trademark disclaimer, DMCA contact.
- `/disclaimer/` — Platform non-affiliation shield (Google, Meta, YouTube, TikTok, Microsoft/LinkedIn) & no financial/media-buying advice notice.
- `/embed/` — `noindex, follow` (canonical `https://ctrchecker.com/`) iframe-ready calculator widget.

---

## 3. Target Audience & User Benefits

### Primary Audience Segments
1. **Performance Marketers & Paid Media Buyers** (Google Ads, Meta, TikTok, LinkedIn, programmatic display) — need rapid CPC/CPM/CTR modeling, Quality Score discount math, ad fatigue checks, and A/B test validation.
2. **SEO Specialists & Content Strategists** — model organic rank CTR curves (including AI Overview erosion), test title tag pixel truncation, and evaluate GSC CTR anomalies.
3. **YouTube Creators & Video Editors** — audit mobile `160×90px` thumbnail legibility, avoid timestamp overlays, and benchmark Browse vs Search vs Suggested CTR.
4. **Email & Lifecycle Marketers** — separate CTR from CTOR (especially post-Apple MPP) and screen subject lines for mobile truncation and spam words.
5. **Marketing Agencies & Data Analysts** — compute true impression-weighted CTR across multi-campaign rollups without spreadsheet averaging errors, and export clean CSV/copied summaries.

### Core User Benefits
- **Instant & Frictionless**: Zero login, zero email gate, zero paywalls, instant keystroke calculation.
- **Privacy-First**: Confidential spend, click, and impression figures stay in browser memory.
- **Diagnostic Context (Not Just Raw Numbers)**: Every calculator pairs math output with 2026 channel/industry medians, visual SVG gauges, and qualitative verdicts.
- **Global Accessibility**: 26-language support including RTL Arabic.

---

## 4. Website & SEO Analysis

### Technical SEO Architecture (Verified)
- **Crawl & Index Controls**:
  - `public/robots.txt` explicitly allows `Googlebot`, `Googlebot-Image`, `Bingbot`, `Slurp`, `DuckDuckBot`, `Baiduspider`, `YandexBot`, `Applebot`, and `User-agent: *` (blocking `/api/`), while explicitly disallowing major AI training/scraping bots (`GPTBot`, `ChatGPT-User`, `CCBot`, `Anthropic-ai`, `Claude-Web`, `ClaudeBot`, `Google-Extended`, `Bytespider`, `PerplexityBot`, `cohere-ai`, `Diffbot`, `Omgilibot`, `FacebookBot`).
  - `public/llms.txt` provides structured LLM citation metadata and links to all 15 tools (note: `robots.txt` blocks `GPTBot`/`PerplexityBot` while `llms.txt` invites AI search citation—an intentional/notable policy tension to keep in mind).
  - Self-referencing HTTPS trailing-slash canonicals on all 45 indexable pages; bidirectional `hreflang` across 26 locales + `x-default` on homepage variants.
  - Automated SEO quality gates exist in `scripts/audit-gsc.js` (`npm run seo:check`) and `scripts/audit-360.js` (`npm run audit:360`), plus IndexNow submission (`scripts/submit-indexnow.js`).
- **Structured Data (`JSON-LD`)**:
  - Root layout: `Organization`, `WebSite`, `WebApplication` (`$0.00`).
  - Homepage & 25 localized homepages: `FAQPage`.
  - All 14 specialized tool pages: `SoftwareApplication` (`$0.00`), `FAQPage`, and `BreadcrumbList` (via `components/Breadcrumb.tsx`).
  - About page: `AboutPage` + `Organization`.

### Page-Wise Keywords & Search Intent
| Route | Target Title (Observed) | Primary Search Intent | Core Keyword Cluster |
| :--- | :--- | :--- | :--- |
| `/` (+ 25 `/[lang]/` locales) | `CTR Checker & Test – Free Click-Through Rate Calculator` | Transactional / Tool (Global Hub) | `ctr checker`, `ctr test`, `check ctr`, `click through rate calculator`, `calculate ctr online` (+ native equivalents in 25 languages in `lib/i18n-seo.ts`) |
| `/youtube-ctr-checker/` | `YouTube CTR Checker (2026) – Impressions & Video Tool` | Platform Tool + How-To | `youtube ctr checker`, `youtube ctr calculator`, `good youtube ctr`, `youtube impressions ctr` |
| `/youtube-thumbnail-ctr-checker/` | `YouTube Thumbnail CTR & Safe-Zone Auditor (2026) – Preview` | Visual Diagnostic Tool | `youtube thumbnail checker`, `thumbnail ctr tester`, `youtube thumbnail preview 160x90`, `thumbnail safe zone` |
| `/google-ads-ctr-checker/` | `Google Ads CTR Checker (2026) – Search & Quality Score` | Commercial PPC Tool | `google ads ctr checker`, `google search ad ctr benchmark`, `adwords ctr calculator` |
| `/seo-ctr-calculator/` | `Organic SERP CTR Calculator (2026) – Google SEO Benchmarks` | SEO Forecasting + Title Audit | `seo ctr calculator`, `organic ctr by position`, `google serp ctr curve`, `title tag pixel checker` |
| `/email-ctr-calculator/` | `Email CTR & CTOR Calculator (2026) – Click-to-Open Rate Tool` | Email Analytics + Copy QA | `email ctr calculator`, `click to open rate calculator`, `ctor vs ctr`, `email subject line tester` |
| `/facebook-ads-ctr-checker/` | `Facebook Ads CTR Checker (2026) – Feed, Stories & Reels` | Paid Social Benchmarking | `facebook ads ctr checker`, `meta ads ctr benchmark`, `instagram reels ads ctr` |
| `/tiktok-ads-ctr-checker/` | `TikTok Ads CTR Calculator (2026) – In-Feed & Spark Ads` | Short-Form Paid Social | `tiktok ads ctr calculator`, `tiktok spark ads ctr`, `good ctr on tiktok ads` |
| `/linkedin-ads-ctr-checker/` | `LinkedIn Ads CTR Calculator (2026) – B2B Rate Checker` | High-CPC B2B Media Buying | `linkedin ads ctr`, `linkedin sponsored content ctr`, `b2b ad ctr calculator` |
| `/ctr-significance-calculator/` | `CTR Statistical Significance Calculator (2026) – A/B Test` | CRO / Experimentation Math | `ctr significance calculator`, `ab test ctr significance`, `two proportion z test calculator` |
| `/ctr-to-cpc-calculator/` | `CTR to CPC Calculator (2026) – Inverse CPC & Budget Tool` | Ad Spend Efficiency | `ctr to cpc calculator`, `how ctr affects cpc`, `cpc savings calculator` |
| `/cpm-to-ctr-calculator/` | `CPM to CTR Calculator (2026) – Ad Yield & Impressions Tool` | Programmatic Media Math | `cpm to ctr calculator`, `cpm ctr formula`, `effective cpc from cpm` |
| `/cpc-cpm-ctr-calculator/` | `CPC CPM CTR Calculator (2026) – Unified Ad Spend Solver` | Multi-Metric Ad Solver | `cpc cpm ctr calculator`, `cpc to ctr`, `cpm to ctr`, `ad spend calculator` |
| `/weighted-ctr-calculator/` | `Weighted CTR Calculator (2026) – Multi-Campaign Pooled` | Agency / Multi-Campaign Reporting | `weighted ctr calculator`, `pooled ctr`, `blended ctr`, `multi campaign ctr` |
| `/expected-ctr-calculator/` | `Expected CTR & Quality Score Calculator (2026) – Google Ads` | PPC Auction Economics | `expected ctr calculator`, `google ads quality score discount`, `below average expected ctr` |

### Internal Linking Audit (Observed in Code)
- **Global Navigation**: `Header.tsx` (Tools mega-menu linking all 15 tools + `/about/`, `/contact/`) and `Footer.tsx` (grouped links to Platform Tools, Analytics Tools, Trust/Legal, and 26 localized homepages).
- **Homepage Grid**: `HomePageContent.tsx` links to 8 featured platform tools in `TOOLS_SHOWCASE` (`google`, `youtube`, `thumb`, `facebook`, `seo`, `cpc-cpm`, `email`, `tiktok`) plus a CTA link to `/youtube-ctr-checker/` in the 5-pillar card.
- **Gaps & Structural Findings Observed**:
  1. **Zero In-Body Cross-Links on the 14 Tool Pages**: None of the 14 `app/<tool-slug>/page.tsx` educational guides contain contextual `<Link>` elements pointing to sister tools (e.g., `/google-ads-ctr-checker/` does not link in-body to `/expected-ctr-calculator/` or `/ctr-to-cpc-calculator/`; `/youtube-ctr-checker/` does not link in-body to `/youtube-thumbnail-ctr-checker/`).
  2. **Broken Fragment Anchor in Breadcrumbs**: `Breadcrumb.tsx` on tool pages links `"Platform Tools"` to `/#tools`, but `components/HomePageContent.tsx` has `id="calculator"` and **no `id="tools"`** on the showcase section.
  3. **Homepage Showcase Omits 6 Tools**: `TOOLS_SHOWCASE` highlights 8 of the 14 specialized tools; `/linkedin-ads-ctr-checker/`, `/ctr-significance-calculator/`, `/ctr-to-cpc-calculator/`, `/cpm-to-ctr-calculator/`, `/weighted-ctr-calculator/`, and `/expected-ctr-calculator/` are reachable via the Header dropdown, Footer, and sitemap, not the homepage showcase cards (and mobile homepage shows only 4 cards).
  4. **Meta `keywords` Inconsistency**: Only `/`, `/[lang]/`, `/cpc-cpm-ctr-calculator/`, `/linkedin-ads-ctr-checker/`, and `/weighted-ctr-calculator/` define `metadata.keywords`; the other 11 tool pages omit `keywords` (minimal impact on Google, minor relevance for Yandex/Bing/internal audits).

### Main SEO Opportunities & Content Gaps
1. **Intent Disambiguation (Critical)**: `docs/01-keyword-research-and-priority-matrix.md` identifies two major non-marketing keyword collisions for "CTR":
   - *Automotive* (`ctr renault`, `ctr honda` / Civic Type R, `ruf ctr`)
   - *US Banking / FinCEN* (`Currency Transaction Report` — check deposits over \$10,000)
   - *Rule*: Always pair `CTR` with `Click-Through Rate`, `Impressions`, `Clicks`, `CPC`, `Ads`, or `SERP` in titles, social captions, and external links.
2. **Unbuilt High-Demand Keyword Silos** (documented in `docs/01-keyword-research-and-priority-matrix.md` but **not yet live** as routes):
   - **Publisher Ad Revenue Silo**: AdSense CTR Checker (`how to check adsense ctr`), AdMob CTR Checker (`how to check admob ctr`).
   - **Additional Ad Platforms**: Amazon PPC CTR Checker, Pinterest Ads CTR Checker, standalone Instagram/Reels CTR Checker.
   - **Metric & Educational Hubs**: Standalone `/ctr-vs-conversion-rate/` (CVR), `/what-is-ctr/`, `/ctr-formula/`, `/good-ctr-benchmarks/`, `/how-to-improve-ctr/`. (Currently absorbed into `/` and `/seo-ctr-calculator/` rather than dedicated landing pages.)
3. **International Subpage Expansion Opportunity**: Currently only `/` is localized across all 26 languages (`/es/`, `/de/`, `/fr/`, etc.); the 14 specialized tool URLs do not yet have dedicated static localized URLs (`/es/youtube-ctr-checker/`, etc.), meaning non-English organic searchers looking for specific platform tools (e.g., *calculadora CTR Google Ads*, *YouTube CTR Rechner*) cannot land directly on a localized URL.
4. **Word-Count Depth Check**: In `app/ctr-significance-calculator/page.tsx` (~501 rendered words in source) and `app/tiktok-ads-ctr-checker/page.tsx` (~761 words), content is lighter than the 800+ word target documented in `plan.md` Invariant 21.
5. **High-CPC Commercial Priority**: LinkedIn B2B Ads, Expected CTR / Quality Score, CTR-to-CPC, and Unified CPC/CPM/CTR carry the highest advertiser CPCs (high AdSense RPM potential once organic rankings scale).

### Relevant Educational & Promotional Topics (Strictly Tied to Live Tools)
- *"How to Read Your YouTube Studio Impressions CTR (and Why Viral Videos Lose CTR)"* -> `/youtube-ctr-checker/`
- *"160×90px Mobile Thumbnail Audit: Fixing Timestamp Overlays Before Publishing"* -> `/youtube-thumbnail-ctr-checker/`
- *"How Lifting CTR by 1% Cuts Your CPC Without Raising Bids (Formula Walkthrough)"* -> `/ctr-to-cpc-calculator/` & `/expected-ctr-calculator/`
- *"Why Averaging Campaign CTRs in Excel Lies to You (Simple vs Weighted Pooled CTR)"* -> `/weighted-ctr-calculator/`
- *"Google AI Overviews & Organic CTR Decay Across Positions 1–10"* -> `/seo-ctr-calculator/`
- *"Stop Calling A/B Tests Early: Two-Proportion Z-Tests Explained for Media Buyers"* -> `/ctr-significance-calculator/`
- *"Email CTR vs CTOR After Apple Mail Privacy Protection (MPP)"* -> `/email-ctr-calculator/`
- *"Detecting Meta Ads Creative Fatigue Before Your CPM Spikes (Frequency >= 2.5)"* -> `/facebook-ads-ctr-checker/`

---

## 5. Brand, Visual & Copy Guidelines

### Colors (Verified in `tailwind.config.js`, `app/layout.tsx`, `public/manifest.json`, `public/logo.png`, `public/og-image.png`)
- **Primary Theme / UI Blue**: `#2563EB` (Tailwind `blue-600`, `manifest.json` `theme_color`)
- **Brand Palette (`tailwind.config.js`)**:
  - `brand.green`: `#1b8c1d` (Cursor burst & checkmark, `"Checker"` wordmark)
  - `brand.darkblue`: `#14456c` (`"CTR"` wordmark, dark navy footer band in `og-image.png`)
  - `brand.blue`: `#1b63cd` (Cursor pointer icon)
  - `brand.black`: `#000000`
- **Canvas & Neutral Surfaces**: `#F8FAFC` (`bg-slate-50`, `manifest.json` `background_color`), `#FFFFFF` cards, `#0F172A` (`slate-900` headings), `#E2E8F0` (`slate-200` borders).
- **Gauge / Diagnostic Semantic Colors**:
  - Alert / Low: `#EF4444` (Red) / `#F59E0B` (Amber)
  - Competitive / Neutral: `#3B82F6` (Blue)
  - Strong / Above Average: `#10B981` (Emerald)
  - Unicorn / Viral Tier: `#A855F7` (Purple)

### Visual Assets (`public/`)
- `public/logo.png` — Horizontal brand lockup (blue cursor + green burst & checkmark + `"CTR Checker"` wordmark)
- `public/og-image.png` — `1200×630` Open Graph social card (*"Is Your Click-Through Rate Good or Bad?"*, 3.42% CTR gauge mockup, platform badges, privacy/benchmark footer)
- `public/icon.svg`, `public/icon-192.png`, `public/icon-512.png`, `public/maskable-icon.png`, `public/apple-touch-icon.png`, `public/favicon.ico`

### Brand Voice & Copy Rules
- **Tone**: Analytical, transparent, privacy-first, crisp, non-hyped, SaaS-utility style.
- **Mandatory Terminology**: Always anchor "CTR" to *Click-Through Rate*, *Impressions*, *Clicks*, *Ad Spend*, *SERP*, or *Marketing*.
- **Clean-Room & Non-Affiliation Compliance**: Never claim official endorsement by Google, Meta, YouTube, TikTok, or Microsoft/LinkedIn. Avoid third-party competitor bashing by name in public promotional copy.
- **Accuracy Rule**: Never fabricate live user counts, unverified customer testimonials, or non-existent integrations (e.g., do not claim "connects directly to your Google Ads account").

---

## 6. Search Performance Data Management & Historical Intelligence Protocol

All exported search console and webmaster reports live inside `marketing-data/`:

```text
marketing-data/
├── google-search-console/   # Google Search Console exports (YYYY/YYYY-MM/ or YYYY/YYYY-Q1/)
├── bing-webmaster/          # Bing Webmaster Tools exports
├── yandex-webmaster/        # Yandex Webmaster exports
├── monthly-reports/         # Dated monthly analysis & MoM/cross-engine comparisons
└── quarterly-reports/       # Dated quarterly analysis & QoQ/cross-engine comparisons
```

### Operational Rules for Future AI Agents
1. **Reporting Period Verification**: Extract the exact start and end dates from each uploaded CSV/XLSX/PDF before filing into `YYYY/YYYY-MM/` or `YYYY/YYYY-Q1/`. If dates are missing or ambiguous, **ask the user before assigning a period**.
2. **Timezone**: Record all report generation timestamps in **`Asia/Kolkata` (UTC+05:30)** (`YYYY-MM-DD`).
3. **Immutability & Separation**: Never modify, rename away, or overwrite original exported files. Keep Google, Bing, and Yandex files strictly separate and never mix external domains into `ctrchecker.com` folders.
4. **Duplicate Detection**: Check file hashes/names/date ranges before ingesting to avoid duplicate storage or double-counted metrics.
5. **Analysis Output Requirements**:
   - Separate **Actual Data** (directly from exports), **Calculated Insights** (MoM/QoQ deltas, CTR opportunity gaps, position brackets), and **Assumptions**.
   - Never compare incompatible date ranges or mismatched metric scopes (e.g., GSC Web Search vs Bing Page Traffic without explicit normalization notes).
   - Cover: Queries/Keywords, Clicks, Impressions, CTR, Average Position, Top Pages, High-Impression/Low-CTR opportunities, Emerging & Declining keywords, Cross-Engine differences (Google vs Bing vs Yandex), and Actionable Content/Social tie-ins mapped to live `ctrchecker.com` URLs.

---

## 7. Social Media Marketing Intelligence

### Official Existing Profiles (Verified in `lib/site-config.ts` & `components/Footer.tsx`)
1. **Facebook**: `https://www.facebook.com/ctrchecker/`
2. **Instagram**: `https://instagram.com/ctrchecker`
3. **LinkedIn**: `https://www.linkedin.com/company/ctrchecker`
4. **Pinterest**: `https://www.pinterest.com/ctrchecker`
5. **Dev.to**: `https://dev.to/ctrchecker`
6. **Medium**: `https://medium.com/@ctrchecker`
7. **Reddit**: `https://www.reddit.com/user/ctrchecker/`
8. **Quora**: `https://www.quora.com/profile/Ctrchecker`
*(Also listed in `siteConfig`: Trustpilot `https://www.trustpilot.com/review/ctrchecker.com` and Product Hunt `https://www.producthunt.com/@ctrchecker`.)*

### Platforms NOT Currently Configured in `siteConfig.socialLinks`
- **X (Twitter)**: Not configured (yet `app/layout.tsx` and tool pages include `twitter:summary_large_image` meta cards).
- **YouTube**: Not configured (major opportunity given YouTube tools are among top search priorities).
- **TikTok**: Not configured (relevant for short-form creator & TikTok Ads audiences).

### Platform-by-Platform Strategy & Content Formats

| Platform | Status | Audience Fit for CTR Checker | High-Leverage Content Formats (Linked to Live URLs) |
| :--- | :--- | :--- | :--- |
| **Pinterest** | Active link in config | Visual marketers, bloggers, YouTubers, e-commerce owners searching benchmarks & cheat sheets | **Vertical Infographics & Cheat-Sheet Pins**: *2026 CTR Benchmarks by Channel*, *YouTube Thumbnail 160×90 Safe-Zone Guide* (`/youtube-thumbnail-ctr-checker/`), *CTR Formula & CPC Impact Visual* (`/ctr-to-cpc-calculator/`). |
| **LinkedIn** | Active company page | B2B SaaS marketers, PPC agencies, CMOs, performance analysts (highest CPC vertical) | **Data Carousels & Diagnostic Posts**: *LinkedIn Thought Leader vs Single Image CTR* (`/linkedin-ads-ctr-checker/`), *Why Simple Average CTR Skew Breaks Agency Reports* (`/weighted-ctr-calculator/`), *Quality Score Discount Breakdown* (`/expected-ctr-calculator/`). |
| **Instagram** | Active profile | Creators, social media managers, DTC media buyers | **Carousels & Short Reels**: *3 Signs Meta Ad Frequency Is Killing Your CTR* (`/facebook-ads-ctr-checker/`), *Email CTR vs CTOR Explained* (`/email-ctr-calculator/`), *Before/After Thumbnail Mobile Zoom Check*. |
| **Facebook** | Active page | SMB advertisers, e-commerce media buyers, marketing groups | **Problem/Solution Posts & Tool Demos**: *How to Tell if Your 1.5% CTR Is Good or Bad* (`/`), *Stop Guessing A/B Winners Early* (`/ctr-significance-calculator/`). |
| **YouTube** | **Not yet linked** (High Priority) | Video creators & advertisers (directly serves 2 flagship tools) | **Shorts & 60–90s Product Walkthroughs**: *YouTube Studio Impressions CTR Walkthrough* (`/youtube-ctr-checker/`), *160×90px Thumbnail Safe-Zone Audit Demo* (`/youtube-thumbnail-ctr-checker/`). |
| **TikTok** | **Not yet linked** (Medium-High) | Creators, UGC advertisers, TikTok Shop & DTC buyers | **Short-Form Screen Demos / Reels**: *Testing Your TikTok Spark Ad CTR vs 2.14% Benchmark* (`/tiktok-ads-ctr-checker/`), *2-Second Hook Diagnostics*. |
| **X (Twitter)** | **Not yet linked** (High Priority) | SEO community, indie hackers, PPC specialists, growth marketers | **Metric Threads & Formula Cards**: *AI Overview CTR Erosion Across Positions 1–10* (`/seo-ctr-calculator/`), *Two-Proportion Z-Test Cheat Sheet* (`/ctr-significance-calculator/`), quick benchmark tables. |
| **Reddit** | Active profile (`u/ctrchecker`) | Practitioners in PPC, SEO, YouTube creator, and email communities (strict anti-spam rules) | **Non-Promotional Diagnostic Help & Transparent Case Math**: Answer "Is my CTR good?" or "How to compute pooled CTR?" with exact math first; share relevant tool URLs only where permitted by subreddit rules. |
| **Quora** | Active profile | High-intent question searchers (*"What is a good CTR?"*, *"How to calculate CTR?"*, *"CTR vs CTOR?"*) | **Structured Educational Answers**: Step-by-step worked examples (`Clicks ÷ Impressions × 100`), 2026 channel medians, and clear citations to specific calculators. |
| **Medium** | Active profile | Broader marketing, creator economy, and analytics readers | **Deep-Dive Tutorials & Use-Case Guides**: *How Lifting CTR Drops CPC Without Raising Bids*, *Auditing Organic Title Tags by Pixel Width*, *Apple MPP & Email CTOR*. |
| **Dev.to** | Active profile | Indie makers, growth engineers, technical SEOs, martech builders | **Technical / Engineering-Meets-Analytics Articles**: *Building a 100% Client-Side, Zero-Telemetry Marketing Math Suite in Next.js*, *Implementing Two-Proportion Z-Tests in TypeScript*, *Static Export + 26-Locale Client Localization Architecture*. |

---

## 8. Content Ideas Directly Connected to Live Pages

1. **Universal Hub (`/`)**: *"11 Channels, 20 Industries: Why a 'Good' 3% CTR on Search Is Terrible on YouTube—and Amazing on LinkedIn"* (Interactive comparison + embeddable widget callout).
2. **YouTube Suite (`/youtube-ctr-checker/`, `/youtube-thumbnail-ctr-checker/`)**: *"The 160×90px Mobile Test: Why 70% of Creators Hide Their Best Hook Behind YouTube's Timestamp"*.
3. **PPC Economics Suite (`/google-ads-ctr-checker/`, `/expected-ctr-calculator/`, `/ctr-to-cpc-calculator/`)**: *"The Hidden Quality Score Tax: How Below-Average Expected CTR Inflates CPC by Up to 400%"*.
4. **Organic SEO (`/seo-ctr-calculator/`)**: *"Ranking #1 Isn't What It Used to Be: Modeling AI Overview CTR Discounts & Pixel-Safe Title Tags"*.
5. **Email (`/email-ctr-calculator/`)**: *"Why Open Rates Lie Post-MPP—And How to Use CTOR + Spam Word Audits Instead"*.
6. **Analytics & CRO (`/ctr-significance-calculator/`, `/weighted-ctr-calculator/`)**: *"The Two Math Mistakes Agencies Make Every Monday: Peeking at A/B Tests & Unweighted CTR Averages"*.
7. **Programmatic & Omni-Channel (`/cpm-to-ctr-calculator/`, `/cpc-cpm-ctr-calculator/`)**: *"Media Plan Reverse Engineering: Solving Impressions, CPM, and CPC Before Spending \$1"*.

---

## 9. Verified vs. Unverified / Discrepancy Log

| Item | Status | Details Observed |
| :--- | :--- | :--- |
| **Core Brand, Domain, 15 Tools, 26 Locales, 45 Sitemap URLs** | **Verified** | Confirmed directly across `app/`, `components/`, `lib/site-config.ts`, `i18n-config.ts`, and `public/sitemap.xml`. |
| **Monetization (AdSense `ca-pub-4493435141784421` + BuyMeACoffee `rajeshrshif`)** | **Verified** | Confirmed in `app/layout.tsx`, `public/ads.txt`, `components/BuyMeACoffee.tsx`, `components/AdPlaceholder.tsx`. |
| **Support Email (`hello@ctrchecker.com` vs `support@ctrchecker.com`)** | **Discrepancy** | Codebase (`site-config.ts`, `layout.tsx`, `privacy`, `terms`, `disclaimer`, `contact`) uses `hello@ctrchecker.com`; `public/llms.txt` lists `support@ctrchecker.com`. Use `hello@ctrchecker.com` as primary until `llms.txt` is aligned. |
| **Parent Company Relationship (`GrowAutoAI`)** | **Partially Verified** | Footer credits `"Powered by GrowAutoAI"` (`https://growautoai.com`), but legal corporate ownership/jurisdiction is not documented on `/about/`, `/terms/`, or `/disclaimer/`. |
| **Legacy Docs vs Live Code Drift** | **Verified Drift** | `docs/README.md` still references "14-Language Matrix" and offline `sw.js` caching, and `docs/02-site-architecture-and-url-tree.md` lists `/linkedin-ctr-checker/` + `/cookies/` + `/sitemap/`. Live code has **26 languages**, `/linkedin-ads-ctr-checker/`, no `/cookies/` or HTML `/sitemap/`, and `sw.js` self-unregisters. |
| **Search performance exports** | **GSC and Bing available** | This snapshot includes the [Search Console workbook](https___ctrchecker.com_-Performance-on-Search-2026-12-03.xlsx) and [Bing daily totals](ctrchecker.com_SearchPerformanceOverview_All_12_3_2026.csv). Yandex data is pending. |
| **Live Traffic, Revenue, AdSense RPM, Social Follower Counts** | **Unverified / Not Present** | Not present in repository; never invent or cite traffic/follower claims unless verified from actual analytics exports. |
| **GKP / SEMrush Figures in `docs/01-*`** | **Historical Research Note** | `docs/01-keyword-research-and-priority-matrix.md` cites screenshot data (`ctr checker` CPC \$7.18 / ₹106–₹789, `ctr linkedin` high bid ₹18,410.50); treat as historical keyword research notes rather than current live campaign performance. |
| **X (Twitter), YouTube, TikTok Official Brand Handles** | **Missing / Unconfigured** | Not present in `lib/site-config.ts` `socialLinks`; verify handle availability/creation before publishing links. |
