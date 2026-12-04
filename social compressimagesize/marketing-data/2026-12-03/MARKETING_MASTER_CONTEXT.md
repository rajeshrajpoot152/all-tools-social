# MARKETING MASTER CONTEXT — CompressImageSize

> **Document Purpose:** Self-contained marketing, SEO, product, brand, analytics, and social media knowledge base for **CompressImageSize** (`https://compressimagesize.com`). Designed so any AI agent (OpenAI Codex, Claude, Gemini, etc.) can plan, analyze, and execute accurate marketing workflows without re-reading the application source code.
> **Generated At:** `2026-12-03 21:50:00 +05:30` (`Asia/Kolkata`)
> **Codebase Analyzed:** `d:\Data Rajesh\All toll\compressimagesize` (Git branch `main`, commit `83e27aa`)

---

## 1. Project & Public Brand Overview

| Attribute | Verified Value | Source in Codebase |
|---|---|---|
| **Public Brand Name** | **CompressImageSize** | `lib/site-config.ts`, `app/layout.tsx`, `public/llms.txt` |
| **Canonical Website URL** | `https://compressimagesize.com` (trailing slash enforced) | `lib/site-config.ts`, `next.config.js` |
| **PWA Short Name** | `CompressImage` | `public/manifest.json` |
| **Official Tagline** | `100% Free & Unlimited • Zero Server Upload • Instant Privacy` | `lib/site-config.ts` |
| **Parent / Creator Attribution** | **GrowAutoAI** (`https://growautoai.com/`) — `"Powered by GrowAutoAI"` | `components/Footer.tsx` |
| **Support / Contact Emails** | `support@compressimagesize.com` (config & privacy policy); `hello@compressimagesize.com` (contact page) | `lib/site-config.ts`, `app/privacy-policy/page.tsx`, `app/contact-us/page.tsx` |
| **Analytics & Verification** | GA4: `G-36FRWYXN2P`; Yandex Verification: `7e1e3ee58e97104f` | `lib/site-config.ts`, `app/layout.tsx` |
| **Business Model & Pricing** | 100% Free, unlimited, zero registration/watermark. AdSense placeholder exists (`public/ads.txt` commented out, `googleAdsensePublisherId` unset) — **no active paid plans or verified ad revenue**. | `lib/site-config.ts`, `public/ads.txt`, `app/page.tsx` |
| **Architecture** | Next.js 14 App Router (`output: 'export'`), React 18, TypeScript 5, Tailwind CSS, HTML5 Canvas + JSZip. Pure static export (`out/`) compatible with Cloudflare Pages, Netlify, Vercel, or Apache. | `package.json`, `next.config.js`, `DEPLOYMENT.md` |

### Core Purpose
CompressImageSize is a privacy-first, client-side online image compression, exact-KB sizing, and format-conversion web platform. Unlike cloud compressors that upload user images to remote servers, all image processing executes locally inside the user's browser memory (HTML5 Canvas API), stripping non-pixel EXIF metadata automatically and supporting 26 international languages (including RTL Arabic).

---

## 2. Important Public Pages & URL Architecture

The site pre-renders **525 canonical URLs** listed in `public/sitemap.xml` (`2026-11-28` lastmod in current file). Trailing slashes are mandatory (`trailingSlash: true`).

### A. Homepages (26 Locales)
- **English Root Homepage (Default / `x-default`):** `https://compressimagesize.com/` (serves the master `compress-image-size` tool)
- **25 Localized Homepages:**
  - `/es/` (Español), `/pt/` (Português), `/id/` (Bahasa Indonesia), `/ar/` (العربية — **RTL**), `/fr/` (Français), `/de/` (Deutsch), `/ja/` (日本語), `/ru/` (Русский), `/tr/` (Türkçe), `/vi/` (Tiếng Việt), `/th/` (ภาษาไทย), `/it/` (Italiano), `/ko/` (한국어), `/pl/` (Polski), `/nl/` (Nederlands), `/sv/` (Svenska), `/zh-cn/` (简体中文), `/zh-tw/` (繁體中文), `/bg/` (Български), `/ca/` (Català), `/el/` (Ελληνικά), `/hi/` (हिन्दी), `/ms/` (Bahasa Melayu), `/uk/` (Українська), `/sw/` (Kiswahili)
- **Note on `/en/`:** Redirected `301` permanently to `/` (`public/_redirects`, `app/[locale]/page.tsx`) to prevent duplicate English content.
- **Note on `/compress-image-size/`:** Statically generated as a route in `app/[locale]/page.tsx`, but excluded from `sitemap.xml` because `/` already serves the `compress-image-size` master tool.

### B. Informational & Legal Pages (English-Only Currently)
| Page | URL | SEO Indexing | Purpose |
|---|---|---|---|
| **How It Works** | `https://compressimagesize.com/how-it-works/` | `index, follow` (Priority 0.6) | 4-stage pipeline explanation, client-side privacy deep dive, automated EXIF removal explanation. |
| **About Us** | `https://compressimagesize.com/about-us/` | `index, follow` (Priority 0.6) | Mission, privacy/speed/26-language pillars. |
| **Contact Us** | `https://compressimagesize.com/contact-us/` | `index, follow` (Priority 0.6) | Support form (posts to `/contact-handler.php` with static fallback UI) and `hello@compressimagesize.com`. |
| **Privacy Policy** | `https://compressimagesize.com/privacy-policy/` | `index, follow` (Priority 0.6) | Zero-upload privacy guarantee, EXIF stripping, GA4 IP-anonymized analytics disclosure, `support@compressimagesize.com`. |
| **Terms of Service** | `https://compressimagesize.com/terms-of-service/` | `index, follow` (Priority 0.6) | Service terms, 100% user file ownership, warranty disclaimer. |
| **Thank You** | `https://compressimagesize.com/thank-you/` | `noindex, follow` | Contact form confirmation page. |

### C. Permanent 301 Redirects Configured (`public/_redirects`)
- `/zh/*` → `/zh-cn/:splat`
- `/en/` → `/` and `/en/*` → `/:splat`
- `/privacy` → `/privacy-policy/`, `/terms` → `/terms-of-service/`, `/about` → `/about-us/`, `/contact` → `/contact-us/`
- 20 consolidated legacy/thin keyword aliases (e.g., `/compress-jpg-online` → `/compress-jpeg/`, `/png-size-reducer` → `/png-compressor/`, `/bulk-image-compressor` → `/`, `/image-size-reducer` → `/reduce-image-size-in-kb/`).

---

## 3. All 20 Live Tools, Mechanics & Technical Limitations

All 20 tools are defined in `lib/tools.json`, localized across all 26 languages in `lib/translations/<slug>.json`, and rendered through `components/tools/registry.ts` → `ImageCompressorApp.tsx` powered by `lib/image-compressor/engine.ts`.

### Complete Catalog of 20 Live Tools

| # | Tool Name | Canonical English URL | Localized Pattern | Category | Output Format | Default Quality | Target KB | Primary Keywords (`tools.json`) |
|---|---|---|---|---|---|---|---|---|
| 1 | **Compress Image Size** | `https://compressimagesize.com/` (also `/compress-image-size/`) | `/{locale}/` | Primary | `original` | 60% | Custom / None | `compress image size`, `compress image`, `image size reducer`, `reduce image size` |
| 2 | **Compress Image to 10KB** | `https://compressimagesize.com/compress-image-to-10kb/` | `/{locale}/compress-image-to-10kb/` | Size Reducer | `original` | 40% | `10 KB` | `compress image to 10kb`, `image to 10kb`, `resize image to 10kb` |
| 3 | **Compress Image to 20KB** | `https://compressimagesize.com/compress-image-to-20kb/` | `/{locale}/compress-image-to-20kb/` | Size Reducer | `original` | 50% | `20 KB` | `compress image to 20kb`, `photo compress 20kb`, `resize image 20kb` |
| 4 | **Compress Image to 30KB** | `https://compressimagesize.com/compress-image-to-30kb/` | `/{locale}/compress-image-to-30kb/` | Size Reducer | `original` | 60% | `30 KB` | `compress image to 30kb`, `image to 30kb`, `reduce image to 30kb` |
| 5 | **Compress Image to 50KB** | `https://compressimagesize.com/compress-image-to-50kb/` | `/{locale}/compress-image-to-50kb/` | Size Reducer | `original` | 70% | `50 KB` | `compress image to 50kb`, `photo compress to 50kb`, `resize image to 50kb` |
| 6 | **Compress Image to 100KB** | `https://compressimagesize.com/compress-image-to-100kb/` | `/{locale}/compress-image-to-100kb/` | Size Reducer | `original` | 80% | `100 KB` | `compress image to 100kb`, `photo to 100kb`, `reduce image size to 100kb` |
| 7 | **Compress Image to 200KB** | `https://compressimagesize.com/compress-image-to-200kb/` | `/{locale}/compress-image-to-200kb/` | Size Reducer | `original` | 85% | `200 KB` | `compress image to 200kb`, `reduce image to 200kb`, `image compressor 200kb` |
| 8 | **Compress Image to 1MB** | `https://compressimagesize.com/compress-image-to-1mb/` | `/{locale}/compress-image-to-1mb/` | Size Reducer | `original` | 90% | `1024 KB` | `compress image to 1mb`, `reduce image to 1mb`, `photo compressor 1mb` |
| 9 | **Resize Image to 20KB** | `https://compressimagesize.com/resize-image-to-20kb/` | `/{locale}/resize-image-to-20kb/` | Size Reducer | `original` | 50% | `20 KB` | `resize image to 20kb`, `resize photo to 20kb`, `resize signature to 20kb` |
| 10 | **Resize Image to 50KB** | `https://compressimagesize.com/resize-image-to-50kb/` | `/{locale}/resize-image-to-50kb/` | Size Reducer | `original` | 70% | `50 KB` | `resize image to 50kb`, `resize photo 50kb`, `resize picture to 50kb` |
| 11 | **Resize Image to 100KB** | `https://compressimagesize.com/resize-image-to-100kb/` | `/{locale}/resize-image-to-100kb/` | Size Reducer | `original` | 80% | `100 KB` | `resize image to 100kb`, `resize picture to 100kb`, `resize photo to 100kb` |
| 12 | **Reduce Image Size in KB** | `https://compressimagesize.com/reduce-image-size-in-kb/` | `/{locale}/reduce-image-size-in-kb/` | Size Reducer | `original` | 75% | Custom / None | `reduce image size in kb`, `image size reducer in kb`, `decrease photo size in kb` |
| 13 | **Compress JPEG** | `https://compressimagesize.com/compress-jpeg/` | `/{locale}/compress-jpeg/` | Format Compressor | `image/jpeg` | 75% | None | `compress jpeg`, `compress jpg`, `reduce jpeg size`, `jpeg compressor` |
| 14 | **PNG Compressor** | `https://compressimagesize.com/png-compressor/` | `/{locale}/png-compressor/` | Format Compressor | `image/png` | 80% | None | `png compressor`, `compress png`, `reduce png size`, `png size reducer` |
| 15 | **Compress GIF** | `https://compressimagesize.com/compress-gif/` | `/{locale}/compress-gif/` | Format Compressor | `image/gif` | 70% | None | `compress gif`, `reduce gif size`, `gif compressor online`, `shrink gif` |
| 16 | **Compress WebP Online** | `https://compressimagesize.com/compress-webp-online/` | `/{locale}/compress-webp-online/` | Format Compressor | `image/webp` | 75% | None | `compress webp`, `webp compressor`, `reduce webp size`, `compress webp online` |
| 17 | **Convert PNG to JPG** | `https://compressimagesize.com/convert-png-to-jpg/` | `/{locale}/convert-png-to-jpg/` | Format Converter | `image/jpeg` | 80% | None | `convert png to jpg`, `png to jpg converter`, `change png to jpg` |
| 18 | **Convert JPG to WebP** | `https://compressimagesize.com/convert-jpg-to-webp/` | `/{locale}/convert-jpg-to-webp/` | Format Converter | `image/webp` | 80% | None | `convert jpg to webp`, `jpg to webp converter`, `jpeg to webp` |
| 19 | **Shopify Image Optimizer** | `https://compressimagesize.com/shopify-image-optimizer/` | `/{locale}/shopify-image-optimizer/` | CMS Optimizer | `image/webp` | 80% | None | `shopify image optimizer`, `optimize shopify images`, `compress shopify photos` |
| 20 | **WordPress Image Reducer** | `https://compressimagesize.com/wordpress-image-reducer/` | `/{locale}/wordpress-image-reducer/` | CMS Optimizer | `image/jpeg` | 75% | None | `wordpress image reducer`, `optimize wordpress images`, `compress wordpress photos` |

### How the Compression Engine Works (`lib/image-compressor/engine.ts`)
1. **Local Memory Loading:** User drops or selects files (`image/*` or `.jpg`, `.jpeg`, `.png`, `.webp`, `.gif`, `.avif`). Files load via `URL.createObjectURL(file)` and decode on an `HTMLImageElement` inside browser RAM. Zero network requests are made.
2. **HTML5 Canvas Rendering & EXIF Stripping:** Images are drawn onto an in-memory `<canvas>` element (`imageSmoothingEnabled = true`, `imageSmoothingQuality = 'high'`). Re-drawing pixel data strips embedded EXIF tags (GPS coordinates, camera model, timestamps).
3. **Format-Specific Behavior:**
   - **Auto (`original`):** Preserves input MIME (`image/png`, `image/webp`, `image/gif`, else `image/jpeg`).
   - **JPEG (`image/jpeg`):** Fills a `#FFFFFF` background before drawing so transparent PNG inputs do not turn black.
   - **PNG (`image/png`):** Applies `quantizeCanvasForPng` (perceptual RGB channel quantization + edge alpha snapping `<10 → 0`, `>245 → 255`) whenever `quality < 0.98`, enabling real Deflate size savings while keeping transparency. If output is still >= input, tries `q - 0.25`.
   - **WebP (`image/webp`):** Encodes via native browser `canvas.toBlob(..., 'image/webp', q)`.
4. **Two Operating Modes:**
   - **Exact Target KB Mode:** If `file.size > targetKb * 1024`, runs a 5-iteration binary search on quality (`0.05` to `0.95`). If quality alone cannot hit the byte threshold, iteratively downscales dimensions across `[0.80, 0.60, 0.45, 0.32, 0.22, 0.15]` with inner quality search.
   - **Quality Slider / Preset Mode:** Compresses at `5%–100%` (presets: Max Save `10%`, Balanced `50%`, Default `60%`, High Quality `80%`, Lossless `95%`) with 200ms debounced real-time recompression. Includes a safety invariant: if not targeting KB and compressed output >= original file size, returns the original file (`0%` savings rather than bloating the file).
5. **Visual QA & Batch Export:**
   - `CompareModal.tsx` offers **Side-by-Side** and interactive **Split Slider** comparison with dimensions, byte savings, and processing time (`ms`).
   - Individual download or batch download as `compressimagesize-optimized.zip` via `JSZip`.

### Verified Technical Limitations (Do Not Overpromise)
- **Max Resolution Cap:** Images exceeding `2560px` (iOS), `3200px` (other mobile), or `4096px` (desktop) are proportionally downscaled to prevent mobile browser memory crashes (`engine.ts`).
- **Output Format Constraints:** Users can select `Auto`, `JPG / JPEG`, `WebP`, or `PNG` in the UI. **AVIF is accepted as an input format only**—there is no AVIF output button.
- **GIF Animation Caveat:** `compress-gif` relies on native browser `canvas.toBlob(..., 'image/gif', q)` without a dedicated multi-frame GIF encoder library; in most browsers, Canvas `toBlob` does not preserve multi-frame GIF animation. **Do not claim multi-frame animated GIF preservation without verifying or updating the engine.**
- **Batch Capacity:** UI copy mentions `1 to 500+ Images`; there is no hardcoded file count limit in code, so large batches are bounded by the user's device RAM.
- **PWA / Contact Form:** `public/sw.js` provides PWA support; `contact-us` posts to `/contact-handler.php`, which requires PHP hosting (gracefully falls back to confirmation UI on pure static hosts).

---

## 4. Target Audience & User Benefits

### Primary Audience Segments
1. **Students, Job Seekers & Visa/Passport Applicants (High-Volume Global Segment — especially India `hi`/`en`, Indonesia `id`, Brazil `pt`, MENA `ar`)**
   - **Pain Point:** Government, university, exam (SSC, UPSC, IBPS, Passport/Visa), and HR portals enforce strict file caps (`10KB`, `20KB`, `30KB`, `50KB`, `100KB`, `200KB`) and reject oversized photos/signatures.
   - **Key Benefit:** Exact Target KB binary-search engine hits tight KB limits automatically without manual trial-and-error, while 100% in-browser processing protects sensitive IDs, passports, and signatures from third-party servers.
2. **E-Commerce Store Owners & CMS Publishers (Shopify, WordPress, WooCommerce)**
   - **Pain Point:** Heavy DSLR/product photos hurt Core Web Vitals (LCP), mobile bounce rates, and SEO rankings; paid CMS plugins add recurring costs or server load.
   - **Key Benefit:** Free, unlimited batch compression + ZIP export, `Convert JPG to WebP`, `Shopify Image Optimizer`, and `WordPress Image Reducer` require no plugins or subscriptions.
3. **Web Developers, Designers & Content Creators**
   - **Pain Point:** Need quick format conversion (`PNG to JPG`, `JPG to WebP`), transparent PNG optimization, side-by-side visual verification, and clean images stripped of camera/GPS EXIF data before publishing.
   - **Key Benefit:** Split-slider visual QA, sub-second local processing, alpha-preserving PNG quantization, and automatic EXIF removal.
4. **Everyday Privacy-First & Low-Bandwidth Users**
   - **Pain Point:** Shrinking large phone/camera photos to `1MB` or under for email attachments, messaging apps, or slow connections without installing software or creating accounts.
   - **Key Benefit:** Works in 26 languages on desktop and mobile browsers, installable as a PWA, with zero signup and zero watermarks.

---

## 5. Website & SEO Intelligence

### Page-Wise Search Intent & Metadata Architecture
- **Homepage (`/`, `/{locale}/`):** Broad high-volume head terms (`compress image size`, `image compressor online`, `reduce image size in kb`). Title: `100% Free Compress Image Size Online | Instant, Lossless & Secure`.
- **Size-Target Pages (`/compress-image-to-{10kb..1mb}/`, `/resize-image-to-{20kb..100kb}/`, `/reduce-image-size-in-kb/`):** High-intent transactional long-tail queries for strict portal/form upload constraints.
- **Format & Converter Pages (`/compress-jpeg/`, `/png-compressor/`, `/compress-webp-online/`, `/compress-gif/`, `/convert-png-to-jpg/`, `/convert-jpg-to-webp/`):** Format-specific optimization and cross-format migration queries.
- **CMS Pages (`/shopify-image-optimizer/`, `/wordpress-image-reducer/`):** Commercial/workflow intent targeting store owners and bloggers.
- **Support/Trust Pages (`/how-it-works/`, `/about-us/`, `/privacy-policy/`, `/terms-of-service/`):** E-E-A-T trust validation and navigational intent.

### Structured Data & Crawl Configuration (Verified)
- **`robots.txt`:** Allows all `/`, points to `https://compressimagesize.com/sitemap.xml`.
- **JSON-LD Implemented:**
  - `/` (`app/page.tsx`): `Organization` (with `sameAs` social links) + `WebApplication` (`Offer` price `0 USD`).
  - `/{locale}/` (`app/[locale]/page.tsx`): `WebSite` with `inLanguage`.
  - Tool pages (`components/ToolPageRenderer.tsx`): `Organization`, `WebApplication`, `BreadcrumbList`, `HowTo`.
- **Hreflang & Canonicals:** Full reciprocal `hreflang` across all 26 locales + `x-default` pointing to English root (`/` or `/{slug}/`).

### Verified SEO Gaps & High-Impact Opportunities (From Code Inspection)
1. **Missing `FAQPage` JSON-LD Schema:** `README.md` mentions `FAQPage` schema, and all 20 tools have FAQ accordions, but `ToolPageRenderer.tsx` does **not** emit `FAQPage` JSON-LD. Adding it (via engineering) can unlock FAQ rich results.
2. **Unlinked Sibling Tools on Tool Pages:** `ImageCompressorApp.tsx` renders only `.slice(0, 8)` of 19 sibling tools in the Related Tools grid, and `#micro-tools` highlights 7 tools. Tools like `compress-image-to-10kb`, `30kb`, `200kb`, `resize-image-to-50kb`, `resize-image-to-100kb`, and `compress-gif` get less contextual body-link equity.
3. **Template Content Overlap Across 20 Tool Pages:** `lib/translations/<slug>.json` defines tool-specific `howToUse` steps, yet `ImageCompressorApp.tsx` renders shared global `dict.how` steps, `dict.privacy`, and `dict.features` on every tool page. Rendering tool-specific steps and use-case blocks would improve topical differentiation across the 20 tool URLs.
4. **Keyword Truncation in Localization:** `lib/tool-localization.ts` overwrites `tools.json` keyword arrays (`3–4` keywords) with shorter `pack.keywords` (`1–2` keywords on tools like `compress-image-size`, `reduce-image-size-in-kb`, `convert-png-to-jpg`, `convert-jpg-to-webp`, `shopify-image-optimizer`, `wordpress-image-reducer`).
5. **Info & Legal Pages Not Localized:** `/how-it-works/`, `/about-us/`, `/contact-us/`, `/privacy-policy/`, `/terms-of-service/` exist only in English.
6. **Broken / Residual `scripts/indexnow-submit.js`:** Currently hardcodes an unrelated template domain (`anyonlinetools.com`) and non-existent routes (`/all-tools/`, `/pricing/`, etc.). **Do not execute as-is**; engineering must update it to `compressimagesize.com` before submitting URLs to Bing/Yandex IndexNow.
7. **Editorial / Use-Case Content Gap:** No `/guides/` or `/blog/` hub exists to capture informational queries such as:
   - Exact photo & signature KB requirements for government/exam/visa portals (mapped to `10KB`, `20KB`, `30KB`, `50KB`, `100KB` tools)
   - Shopify & WordPress image optimization checklists for Core Web Vitals / LCP (mapped to `shopify-image-optimizer`, `wordpress-image-reducer`, `convert-jpg-to-webp`)
   - WebP vs JPEG vs PNG comparison & transparency guide (mapped to `png-compressor`, `compress-webp-online`, `convert-png-to-jpg`)
   - How EXIF & GPS metadata leaks happen and how canvas compression strips them (mapped to `/how-it-works/` and `/privacy-policy/`)
8. **Missing Google & Bing Webmaster Verification Tags:** `siteConfig.yandexVerification` is configured, while `siteConfig.googleSiteVerification` is unset in `lib/site-config.ts`.

---

## 6. Brand, Visual & Copywriting Guidelines

### Color Palette (`tailwind.config.js` & `app/layout.tsx`)
- **Primary Brand Blue:** `#2563EB` (`primary-600` Deep Trust Royal Blue — also PWA `theme_color`)
  - Scale: `50: #EFF6FF`, `100: #DBEAFE`, `200: #BFDBFE`, `300: #93C5FD`, `400: #60A5FA`, `500: #3B82F6`, `600: #2563EB`, `700: #1D4ED8`, `800: #1E40AF`, `900: #1E3A8A`
- **Primary CTA Orange:** `#FF6C0D` (`action-orange`, hover `#E05D04`)
- **Savings / Success Green:** `#78C800` (`savings-green`), alongside Tailwind `emerald-600` / `emerald-700`
- **Surfaces & Dark Contrast:** Light background `#F8FAFC`, Card `#FFFFFF`, Border `#E2E8F0`, Muted `#F1F5F9`, Hero/Summary Dark `#0F172A` (`slate-900`)

### Typography & Visual Assets
- **Font Family:** `Poppins` (weights 300–900, fallback `system-ui, -apple-system, sans-serif`)
- **Logo & Icons:**
  - Full Logo: `public/images/logo.png` (and `public/logo.png`, `public/images/logo-d.png`)
  - Icon Mark: `public/images/logo-icon.png`, `public/icon.svg`, `public/icon-192.png`, `public/icon-512.png`, `public/apple-touch-icon.png`
  - Social / OpenGraph Banner: `public/images/og-image.jpg` (1200×630) & `public/images/banner.jpg`
  - 3-Step Illustrations: `public/images/step-1.svg`, `public/images/step-2.svg`, `public/images/step-3.svg`
  - Locale Flags: 26 SVGs in `public/flags/<locale>.svg`

### Brand Voice & Messaging Rules
- **Tone:** Direct, privacy-reassuring, fast, practical, and free of exaggerated hype.
- **Core Value Pillars:** (1) Zero server uploads / 100% browser memory privacy, (2) Exact KB precision for strict upload portals, (3) 100% free with no account or watermarks, (4) Multi-format + 26-language accessibility.
- **Mandatory Attribution Consistency:** Always refer to the public product as **CompressImageSize** (`https://compressimagesize.com`), never by repository slug (`compress-image-size`).

---

## 7. Search Performance Data Management (`marketing-data/`)

All Search Console, Bing Webmaster, and Yandex Webmaster exports live in `marketing-data/` and follow `marketing-data/README.md`:
- `marketing-data/google-search-console/YYYY/YYYY-MM/` (or `YYYY/YYYY-Q1/`)
- `marketing-data/bing-webmaster/YYYY/YYYY-MM/` (or `YYYY/YYYY-Q1/`)
- `marketing-data/yandex-webmaster/YYYY/YYYY-MM/` (or `YYYY/YYYY-Q1/`)
- `marketing-data/monthly-reports/YYYY/YYYY-MM/`
- `marketing-data/quarterly-reports/YYYY/YYYY-Q1/`
- `marketing-data/INGESTION_LEDGER.md` (SHA-256 deduplication and historical tracking)

**Current Status (`2026-12-03 21:50:00 +05:30`):** Folder structure and ledger initialized. **Zero raw search performance exports have been ingested yet.** Future AI agents must inspect actual exported files first, verify `compressimagesize.com` property match, ask if dates are ambiguous, record `Asia/Kolkata` timestamps, and strictly separate `[ACTUAL DATA]`, `[CALCULATED]`, and `[ASSUMPTION / HYPOTHESIS]`.

---

## 8. Social Media Marketing Intelligence

### Verified Channel Inventory (`lib/site-config.ts`)
- **Configured Profiles (9):**
  - LinkedIn: `https://www.linkedin.com/company/compressimagesize/`
  - Pinterest: `https://in.pinterest.com/compressimagesize/`
  - Facebook: `https://www.facebook.com/CompressImagesize/`
  - Dev.to: `https://dev.to/compressimagesize`
  - Medium: `https://medium.com/@compressimagesize`
  - Reddit: `https://www.reddit.com/user/compressimagesize/`
  - Quora: `https://www.quora.com/profile/Compressimagesize`
  - Trustpilot: `https://trustpilot.com/review/compressimagesize.com`
  - Product Hunt: `https://www.producthunt.com/@compressimagesize`
- **Not Yet Configured in `siteConfig` (Expansion Opportunities):** X (Twitter), Instagram, YouTube, TikTok.

### Platform-by-Platform Strategy & Content Matrix (Mapped to Actual URLs)

| Platform | Status | Audience Fit for CompressImageSize | Best Content Formats | Concrete Content Angles Mapped to Live URLs |
|---|---|---|---|---|
| **Pinterest** | Active (`in.pinterest.com/compressimagesize/`) | High — bloggers, Etsy/Shopify sellers, students, DIY designers searching visual cheat sheets | Vertical Pinterest pins, step-by-step infographics, size-chart cheat sheets | 1) Infographic pin: *"Passport, Visa & Exam Photo Size Cheat Sheet (10KB–200KB)"* → `/compress-image-to-20kb/`, `/compress-image-to-50kb/`<br>2) *"PNG vs JPG vs WebP: When to Use Each"* → `/convert-jpg-to-webp/`, `/convert-png-to-jpg/`<br>3) *"Shopify Image Optimization Checklist"* → `/shopify-image-optimizer/` |
| **LinkedIn** | Active (`linkedin.com/company/compressimagesize/`) | High — e-commerce managers, SEO specialists, web agencies, privacy-focused teams | Carousels, problem/solution posts, Core Web Vitals mini-case workflows | 1) Carousel: *"Why Uploading IDs & Contracts to Cloud Compressors Is a Privacy Risk (And How Client-Side Canvas Solves It)"* → `/how-it-works/`, `/privacy-policy/`<br>2) *"Cut Shopify & WordPress Page Weight Without Paid Plugins"* → `/shopify-image-optimizer/`, `/wordpress-image-reducer/` |
| **Facebook** | Active (`facebook.com/CompressImagesize/`) | High — small business owners, students, everyday mobile users, regional communities (India, LATAM, SEA) | Short demo clips, quick-tip graphics, localized posts (ES/PT/HI/ID/AR) | 1) Problem/solution post: *"Form rejecting your 2MB photo? Shrink it to exact 20KB or 50KB in seconds—no signup, no watermark"* → `/compress-image-to-20kb/`, `/compress-image-to-50kb/`<br>2) Multilingual share highlighting native language pages (`/hi/`, `/es/`, `/pt/`, `/id/`) |
| **Dev.to** | Active (`dev.to/compressimagesize`) | Very High — frontend devs, indie hackers, performance engineers | Technical tutorials, architecture breakdowns, WebP/Canvas engineering guides | 1) Tutorial: *"How Client-Side Image Compression Works with HTML5 Canvas & Binary Search Target-KB Sizing"* → `/how-it-works/`, `/reduce-image-size-in-kb/`<br>2) *"Stripping EXIF & GPS Metadata Automatically Before Image Upload"* → `/compress-jpeg/`<br>3) *"PNG Perceptual Color Quantization in Browser RAM"* → `/png-compressor/` |
| **Medium** | Active (`medium.com/@compressimagesize`) | High — tech-curious founders, bloggers, WordPress/Shopify creators | Long-form tutorials, comparisons, privacy explainers | 1) *"How to Speed Up Your WordPress Media Library Without Installing Bloated Plugins"* → `/wordpress-image-reducer/`<br>2) *"JPG to WebP Conversion: Boosting PageSpeed & Core Web Vitals"* → `/convert-jpg-to-webp/`, `/compress-webp-online/` |
| **Reddit** | Active (`reddit.com/user/compressimagesize/`) | Moderate/High (strict anti-spam rules!) — `r/shopify`, `r/wordpress`, `r/webdev`, `r/privacy`, `r/SEO` | Helpful answers in threads, transparent tool walkthroughs (no link-dumping) | Engage only where relevant to privacy-first image compression, Core Web Vitals, or exact-KB form resizing; lead with technical steps and link only when permitted by subreddit rules → `/`, `/how-it-works/`, `/shopify-image-optimizer/` |
| **Quora** | Active (`quora.com/profile/Compressimagesize`) | High — high-intent Q&A searches ("how to compress photo to 20kb without losing quality", "are online image compressors safe") | Problem/solution answers with clear step-by-step instructions | Answer evergreen questions on shrinking passport/exam photos to 10KB/20KB/50KB/100KB and EXIF privacy → `/compress-image-to-20kb/`, `/compress-image-to-50kb/`, `/compress-image-to-100kb/`, `/how-it-works/` |
| **YouTube** | Not Configured Yet | Very High — visual tutorial searchers ("compress image to 20kb", "shopify image optimization") | 60s Shorts + 2–4 min screen-recorded product demos | 1) Screen demo: *"How to Resize Photo & Signature to 20KB Online Safely"* → `/resize-image-to-20kb/`<br>2) *"Bulk Compress 50 Product Images to WebP for Shopify & Download as ZIP"* → `/shopify-image-optimizer/` |
| **Instagram** | Not Configured Yet | Moderate/High — creators, D2C store owners, students | Reels (30s screen demos), educational carousels | 1) Carousel: *"5 Image Mistakes Slowing Down Your Online Store"* → `/shopify-image-optimizer/`<br>2) Reel: *"Before/After Split Slider: 2MB Photo to 50KB in 1 Second"* → `/compress-image-to-50kb/` |
| **TikTok** | Not Configured Yet | Moderate/High — students, creators, small online sellers | 15–30s problem/solution screen recordings | Quick visual hook: *"Application says max 20KB? Watch this—zero upload, 100% private"* → `/compress-image-to-20kb/` |
| **X (Twitter)** | Not Configured Yet (`twitter` field empty in `siteConfig`) | Moderate — indie makers, web devs, SEO community | Short product demos, performance threads, build-in-public tips | Threads on client-side privacy, WebP conversion savings, and browser-based ZIP batching → `/`, `/convert-jpg-to-webp/` |

> **Social Publishing Guardrail:** Always use real `compressimagesize.com` URLs, never fabricate user metrics or Search Console wins, avoid cross-posting identical spam, and respect community self-promotion rules (especially Reddit & Quora).

---

## 9. Verified vs. Unverified Information Ledger

Future AI agents **must** respect the distinction below so no unverified claim is ever presented as a proven metric:

| Claim / Item | Status | Notes & Evidence |
|---|---|---|
| Domain `https://compressimagesize.com` & brand `CompressImageSize` | **VERIFIED** | `lib/site-config.ts`, `app/layout.tsx`, `public/robots.txt`, `public/sitemap.xml` |
| Parent attribution `GrowAutoAI` (`https://growautoai.com/`) | **VERIFIED** | `components/Footer.tsx` line 323 |
| 20 canonical tools & 26 locales (`ar` RTL) | **VERIFIED** | `lib/tools.json`, `components/tools/registry.ts`, `i18n-config.ts`, `lib/translations/*.json` |
| 100% client-side HTML5 Canvas execution, zero upload, EXIF strip, JSZip batch, CompareModal | **VERIFIED** | `lib/image-compressor/engine.ts`, `zip.ts`, `CompareModal.tsx` |
| Target KB binary search + dimension downscaling + mobile/desktop `MAX_DIM` caps (`2560`/`3200`/`4096`) | **VERIFIED** | `lib/image-compressor/engine.ts` lines 72–175 |
| 9 configured social/review URLs (`siteConfig.socialLinks`) | **VERIFIED** | `lib/site-config.ts` lines 42–52 (live external account activity not checked offline) |
| `"WebAssembly"` phrasing in UI copy (`dict.privacy`) | **UNVERIFIED / COPY DISCREPANCY** | Marketing/UI copy says "HTML5 Canvas and WebAssembly", but `engine.ts` uses native HTML5 Canvas + JS only (no `.wasm` files exist in the repository). Say **"HTML5 Canvas & JavaScript"** in technical claims. |
| `"10M+ Images Processed Locally"`, `"99.8% Visual Quality Retention"`, `"75% Average File Size Saved"` | **UNVERIFIED MARKETING COPY** | Hardcoded UI stat counters in `ImageCompressorApp.tsx` lines 863–880; no backing dataset in repo. Do not cite as measured telemetry unless verified by user. |
| `"120,000+ files"` benchmark table (`SSIM 0.984 / 0.996 / 0.981`, `<42ms / <58ms / <35ms`), `"ISO 27001 compliant"`, `"W3C WCAG 2.1 AAA"`, reviewer `"Alex Rivera"` | **UNVERIFIED EDITORIAL COPY** | Hardcoded in `lib/i18n-dictionary.ts` & `ImageCompressorApp.tsx`; no test logs or certification docs in repo. |
| Animated GIF multi-frame compression (`compress-gif`) | **CAVEAT / UNVERIFIED** | `engine.ts` calls `canvas.toBlob(..., 'image/gif', q)` without a dedicated GIF frame encoder; do not promise multi-frame animation retention without testing. |
| Search exports and AdSense revenue | **GSC and Bing available** | The [Search Console workbook](https___compressimagesize.com_-Performance-on-Search-2026-12-03.xlsx) and [Bing daily totals](compressimagesize.com_SearchPerformanceOverview_All_12_3_2026.csv) are in this snapshot. Yandex and AdSense revenue data are pending. `public/ads.txt` is a commented placeholder in the source review. |
| Google Search Console verification token, X/Instagram/YouTube/TikTok accounts | **MISSING / UNCONFIGURED** | Not present in `lib/site-config.ts`. |
