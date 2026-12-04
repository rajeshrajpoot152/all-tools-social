# MARKETING MASTER CONTEXT — DeleteEXIF

**Last Updated:** 2026-12-03 21:16 IST (`Asia/Kolkata`)  
**Canonical Website:** `https://deleteexif.com`  
**Public Brand Name:** DeleteEXIF  
**Parent / Associated Organization:** GrowAutoAI (`https://growautoai.com`) — verified via footer attribution (`Powered by GrowAutoAI`) and Schema.org `Organization.sameAs`  
**Official Contact:** `hello@deleteexif.com`  
**Purpose of This File:** Complete, self-contained marketing, SEO, product-truth, brand, and search-data knowledge base so AI agents (OpenAI Codex and others) can execute marketing, content, SEO, and reporting workflows without re-reading application source code.

---

## 1. Executive Brand & Business Summary

### 1.1 Identity & Positioning
- **Public Brand:** **DeleteEXIF** (never substitute internal repo/package names like `deleteexif` or `delete-exif` as brand copy; always use **DeleteEXIF**).
- **Core Value Proposition:** A **100% free, zero-sign-up, client-side in-browser privacy utility** that inspects and strips hidden EXIF, IPTC, XMP, GPS, and document metadata directly inside browser memory (RAM) with **zero server uploads**.
- **Tagline / Trust Anchors (Verified in UI & Metadata):**
  - *Zero Cost · No Sign-Up · Client-Side Privacy*
  - *Files never leave your device. Zero cloud uploads.*
  - *Lossless Bit-Level Stripping* (for supported binary image formats: JPEG, PNG, WebP)
  - *Offline-capable PWA* (installable Progressive Web App with service worker caching)
- **Business Model & Monetization (Verified):**
  - **100% Free Forever** (`Offer.price = "0.00" USD`, no paywalls, no account creation, no daily file-count lockouts).
  - **Voluntary Creator Support:** Buy Me A Coffee widget (`data-id="rajeshrshif"`).
  - **Declared Future/Potential Revenue:** `privacy/page.tsx` states contextual Google AdSense advertising may be displayed to sustain the free service (no active AdSense script tag is currently embedded in `app/layout.tsx`).
- **Parent / Ecosystem Relationship:**
  - Footer (`components/Footer.tsx`) credits `Powered by GrowAutoAI` linking to `https://growautoai.com`.
  - JSON-LD `Organization` (`app/layout.tsx`) includes `https://growautoai.com` in `sameAs`.
  - Specific corporate legal entity name, registration jurisdiction, and founding team bios are **not verified** in the codebase.

---

## 2. Product Capabilities, Technical Truth & Strict Accuracy Guardrails

> **CRITICAL FOR MARKETING ACCURACY:** Future AI agents must distinguish between **verified live code behavior** (`lib/metadataEngine.ts`, `components/ExifRemoverTool.tsx`, `lib/zipHelper.ts`) and **marketing/spec copy** that exceeds or lags behind implementation. Never promote unimplemented features as live.

### 2.1 How the Tool Actually Works (Verified in Code)
1. **Input Methods:** Drag & drop, file browser selection, or direct clipboard paste (`Ctrl+V`) in `components/ExifRemoverTool.tsx`.
2. **Parallel Client-Side Execution:** Processes files concurrently in browser RAM (`Promise.all`) using HTML5 `ArrayBuffer`, `DataView`, `Uint8Array`, `TextDecoder`, and `Blob` APIs. Nothing is uploaded to any server.
3. **Format-Specific Stripping Engines (`lib/metadataEngine.ts`):**
   - **JPEG (`.jpg`, `.jpeg`, `.jpe`):** **True lossless binary segment stripping (`stripJpegLossless`).** Keeps SOI (`0xFFD8`), standard JFIF `APP0`, standard 14-byte Adobe `APP14`, and entropy-coded pixel scan (`0xFFDA` through last `0xFFD9` EOI). Strips `APP1`–`APP15` (EXIF, XMP, C2PA `APP11`, IPTC `APP13`, etc.), `COM` (`0xFE`), non-standard `APP0`, and trailing bytes after `0xFFD9` (e.g., appended C2PA JUMBF). Zero DCT recompression.
   - **PNG (`.png`):** **True lossless chunk allowlist stripping (`stripPngLossless`).** Preserves only critical/display/APNG chunks (`IHDR`, `PLTE`, `IDAT`, `tRNS`, `cHRM`, `gAMA`, `sRGB`, `sBIT`, `IEND`, `acTL`, `fcTL`, `fdAT`). Drops `eXIf`, `tEXt`, `zTXt`, `iTXt`, `tIME`, `pHYs`, `iCCP`, `c2pa`, and any trailing data after `IEND`. Preserves alpha transparency.
   - **WebP (`.webp`):** **True lossless RIFF chunk allowlist stripping (`stripWebpLossless`).** Preserves `VP8 `, `VP8L`, `VP8X`, `ALPH`, `ANIM`, `ANMF`, clears EXIF (`0x08`), XMP (`0x04`), and ICCP (`0x20`) bits in `VP8X`, updates RIFF size header, and drops `EXIF`, `XMP `, `ICCP`, `c2pa`.
   - **PDF (`.pdf`):** **Offset-preserving binary/text sanitization (`parseAndSanitizePdf`).** Blank-replaces `Author`, `Title`, `Creator`, `Producer`, `Subject`, `Keywords`, `CreationDate`, `ModDate`, and `<x:xmpmeta>...</x:xmpmeta>` streams with equal-length spaces so PDF `xref` byte offsets do not break.
   - **TIFF (`.tif`, `.tiff`) & Other Browser-Renderable Images (`.heic`, `.avif`, etc.):** Uses `parseTiffIFD` (for TIFF) plus **HTML5 `<canvas>` fallback (`cleanWithCanvas`)** at `0.98` quality. *Accuracy note:* Canvas fallback re-encodes pixels and only works if the user's browser natively decodes that format (e.g., HEIC in Safari/iOS). If the browser cannot decode the image, `cleanWithCanvas` resolves to the original `file` unchanged.
4. **Live Privacy Audit & AI/C2PA Detection (`detectAiAndVideo`):**
   - Scans up to the first 512 KB for Generative AI / C2PA signatures: **C2PA / Content Credentials**, **Stable Diffusion / ComfyUI / Automatic1111 / Fooocus / NovelAI / InvokeAI** (including prompt extraction), **Midjourney**, **OpenAI DALL·E 3 / ChatGPT**, **Adobe Firefly**, **Microsoft Copilot / Bing Designer**, **Google Imagen / Gemini / SynthID**, and AI video tags (`sora`, `runway`, `pika`, `kling`, `luma`, `haiper`).
   - Expandable **Before & After Privacy Audit** drawer displays GPS Coordinates, Camera/Device, Capture Timestamp, Software/Editor, bytes saved, and "Already Clean / Verified Clean" re-upload verification (`isAlreadyClean`).
5. **Batch Export (`lib/zipHelper.ts`):**
   - Single file downloads as `cleaned_<originalName>`.
   - Multi-file batches package into a client-side uncompressed `.ZIP` archive (`Cleaned_Photos_DeleteEXIF.zip`).
   - **Code vs. Copy Discrepancy:** `ExifRemoverTool.tsx` caps a single drop/selection at **100 files** (`slice(0, 100)`), whereas copy in `lib/pillarContent.ts` states **"up to 20 images"**. In public marketing, conservatively cite **batch processing (up to 20–100 files per queue depending on device RAM)** or stick to verified safe phrasing ("batch clean multiple photos at once to ZIP").
6. **PWA Offline Mode (`public/manifest.json` + `public/sw.js`):**
   - Installable standalone web app; caches shell assets for offline/airplane-mode usage after initial visit.

### 2.2 Features / Formats NOT Yet Implemented (DO NOT Promote as Verified Binary Strippers)
- **Video (`MP4`, `MOV`, `M4V`, `AVI`, `MKV`, `WEBM`):** Although `/remove-metadata-from-video/` exists as a live landing page and `detectAiAndVideo` flags video files, `lib/metadataEngine.ts` does **not** implement MP4/MOV `moov`/`udta` binary atom stripping, and the `<input accept="...">` attribute in `ExifRemoverTool.tsx` does **not** include video MIME types/extensions. Video files fall back to `cleanWithCanvas`, which fails on video and returns the original file.
- **DSLR RAW (`DNG`, `CR2`, `CR3`, `NEF`, `ARW`, `RAF`):** Although `/remove-metadata-from-raw-images/` exists as a live landing page, `metadataEngine.ts` has no RAW MakerNote/DNG binary stripper and `<input accept="...">` does not list RAW extensions.
- **Word / Excel (`.docx`, `.xlsx`):** Mentioned in `README.md`, **not implemented** in `metadataEngine.ts` or `ExifRemoverTool.tsx`.
- **Planned UI Specs NOT in Current UI (`docs/feature-and-ui-specs.md`):** No `Ctrl+K` quick search modal, no `[🔗 Load from URL]` tab, no 5 category filter tabs (`All/EXIF/GPS/IPTC/XMP`), no interactive OpenStreetMap pin widget (GPS coordinates display as text numbers only), and no separate "Remove GPS Location Only (Photographer Mode)" toggle (the tool strips all metadata headers together).

---

## 3. Target Audience & User Benefits

### 3.1 Primary Audience Segments
1. **Everyday Privacy-Conscious Users & Social Sharers:** Want to strip home/school/workplace GPS coordinates before sending photos via Email, AirDrop, Discord, forums, or messaging apps.
2. **Online Marketplace Sellers (eBay, Craigslist, Facebook Marketplace, OLX):** Need to prevent buyers/strangers from tracing home addresses from product photos.
3. **Photographers & Content Creators:** Want lossless JPEG/PNG/WebP cleaning without blurry canvas recompression, plus bulk ZIP cleaning for client deliveries or proof sets.
4. **AI Image Creators & Prompt Engineers:** Need to strip `tEXt`/`iTXt` generation prompts, seeds, sampler settings, and C2PA provenance tags from Stable Diffusion/ComfyUI/Midjourney/DALL·E PNGs and JPEGs.
5. **Web Developers & Technical SEOs:** Want leaner JPEG/PNG/WebP assets (stripping bloated XMP/ICC/edit-history headers to improve LCP and PageSpeed) while preserving sRGB/alpha transparency.
6. **Legal, Corporate, HR & Academic Professionals:** Need to sanitize confidential PDFs (`Author`, `Creator`, `Producer`, timestamps, XMP) locally without uploading sensitive contracts or blind-review papers to cloud servers.
7. **Journalists, Activists & Researchers:** Require zero-telemetry, offline-capable sanitization to avoid hardware fingerprinting and location leaks.
8. **Android & macOS Users Seeking Zero-Install Alternatives:** Want a browser tool instead of sketchy Play Store permissions, macOS Preview workarounds, or complex ExifTool CLI commands.

### 3.2 Core User Benefits
- **Zero Privacy Paradox:** Photos/PDFs never leave local RAM (GDPR/CCPA friendly).
- **Zero Quality Loss (JPEG/PNG/WebP):** Binary segment/chunk removal avoids DCT re-encoding and preserves PNG alpha transparency.
- **Zero Friction:** No account, no email, no install, `Ctrl+V` clipboard paste, instant ZIP export.
- **Verifiable Cleanliness:** Re-uploading a cleaned image triggers a "Verified Clean" confirmation, and the Privacy Audit drawer shows before/after findings.

---

## 4. Complete Live Site Architecture & URL Inventory

- **Domain:** `https://deleteexif.com` (strict HTTPS, non-www, trailing-slash canonicals enforced via `.htaccess`).
- **Total Canonical Sitemap URLs (`public/sitemap.xml`):** **420 URLs** across **26 locales**.
- **Locale Rules:**
  - English (`en`) is served strictly at **root** (`/`, `/<slug>/`). `/en/` and `/en/<slug>/` 301-redirect to root via `.htaccess`.
  - Non-English locales (25) are served at `/{lang}/` and `/{lang}/{slug}/`:  
    `zh`, `zh-tw`, `es`, `fr`, `ar` (RTL), `ru`, `pt`, `id`, `de`, `ja`, `ko`, `it`, `tr`, `sw`, `vi`, `hi`, `th`, `pl`, `nl`, `sv`, `bg`, `ca`, `el`, `ms`, `uk`.
  - Legal pages are **English-only at root** (`/about/`, `/privacy/`, `/terms/`, `/contact/`).

### 4.1 Live Pages, Metadata & Search Intent Map (English Canonical URLs)

| Page / Tool | Canonical URL | Primary Meta Title (`pillarTranslations` / `homeTranslations` / Page) | Primary Search Intent & Keywords | Tool Engine Status |
|---|---|---|---|---|
| **Homepage (Master Hub)** | `https://deleteexif.com/` | `Free Online EXIF Remover – Strip Photo Metadata & GPS Instantly` | Core brand & broad tool (`delete exif`, `remove exif data online`, `delete photo metadata`, `strip gps from photo`) | Live (JPEG/PNG/WebP/PDF + Canvas fallback) |
| **Core EXIF Remover** | `https://deleteexif.com/remove-exif-data/` | `Remove EXIF Data Online Free - 100% In-Browser Privacy Tool` | Transactional tool (`remove exif data`, `delete exif online`, `strip photo metadata`, `exif cleaner`) | Live (Lossless binary for JPEG/PNG/WebP) |
| **Clear Photo Metadata** | `https://deleteexif.com/clear-metadata-from-photo/` | `Clear Metadata From Photo - Secure Online Photo Privacy Tool` | Consumer/social sharing (`clear metadata from photo`, `clean photo metadata`, `sanitize picture`) | Live |
| **Delete Image Metadata** | `https://deleteexif.com/delete-image-metadata/` | `Delete Image Metadata - Strip Hidden Tags & Optimize File Size` | Web/dev optimization (`delete image metadata`, `strip image tags`, `reduce image file size`) | Live |
| **Remove GPS Location** | `https://deleteexif.com/remove-gps-location-from-photo/` | `Remove GPS Location From Photo - Strip Geotags Online Free` | Anti-doxxing/geotag privacy (`remove gps location from photo`, `strip geotag online`, `delete photo coordinates`) | Live |
| **View EXIF Data Online** | `https://deleteexif.com/view-exif-data-online/` | `View EXIF Data Online Free - Photo Metadata Inspector` | Inspection/audit (`view exif data online`, `exif viewer free`, `inspect photo metadata`, `check photo gps`) | Live (Inspector + Audit Drawer) |
| **Bulk EXIF Remover** | `https://deleteexif.com/bulk-exif-remover/` | `Bulk EXIF Remover Online - Batch Clean Multiple Photos Free` | High-volume batching (`bulk exif remover`, `batch remove exif data`, `clean multiple photos metadata`) | Live (Parallel queue + Client ZIP) |
| **JPEG Metadata Stripper** | `https://deleteexif.com/remove-metadata-from-jpeg/` | `Remove JPEG Metadata Online - Lossless JPG EXIF Stripper` | Format specialist (`remove metadata from jpeg`, `remove exif from jpg`, `lossless jpeg cleaner`) | Live (Binary `APP1`–`APP15`/`COM` stripper) |
| **PNG Metadata Cleaner** | `https://deleteexif.com/remove-metadata-from-png/` | `Remove PNG Metadata Online - Strip tEXt, zTXt & iTXt Chunks` | Format & AI prompt specialist (`remove metadata from png`, `png chunk cleaner`, `clean png ai prompt`) | Live (Strict chunk allowlist + Alpha safe) |
| **WebP Metadata Cleaner** | `https://deleteexif.com/remove-metadata-from-webp/` | `Remove WebP Metadata Online - Clean Google WebP EXIF & XMP` | Web performance (`remove metadata from webp`, `clean webp exif`, `webp xmp remover`) | Live (RIFF chunk allowlist + `VP8X`) |
| **HEIC Metadata Cleaner** | `https://deleteexif.com/remove-metadata-from-heic/` | `Remove HEIC Metadata Online - Clean iPhone Photo EXIF & GPS` | Apple iOS users (`remove metadata from heic`, `clean heic exif`, `iphone photo metadata remover`) | Partial (Canvas fallback; browser-dependent) |
| **RAW Image Cleaner** | `https://deleteexif.com/remove-metadata-from-raw-images/` | `Remove RAW Image Metadata Online - Clean DNG, CR2, NEF & ARW` | Pro DSLR/mirrorless (`remove metadata from raw images`, `dng/cr2/nef/arw exif cleaner`) | **Page Live / Engine Unfinished** (No binary RAW stripper) |
| **PDF Metadata Sanitizer** | `https://deleteexif.com/remove-metadata-from-pdf/` | `Remove PDF Metadata Online - Clean Author, Title & Edit History` | Document security (`remove metadata from pdf`, `strip pdf author name`, `sanitize pdf online`) | Live (Offset-preserving Info + XMP blanking) |
| **Video Metadata Cleaner** | `https://deleteexif.com/remove-metadata-from-video/` | `Remove Video Metadata Online - Strip MP4 & MOV Location Tags` | Video privacy (`remove metadata from video`, `strip video metadata`, `clean mp4 metadata`) | **Page Live / Engine Unfinished** (Detection only; no MP4/MOV atom stripper) |
| **Android Guide & Tool** | `https://deleteexif.com/remove-exif-data-android/` | `How to Remove EXIF Data on Android - Photo Privacy Guide & Tool` | Mobile OS guide (`remove exif data android`, `remove photo location android`, `strip metadata samsung`) | Live (Mobile browser tool + guide) |
| **Mac Guide & Tool** | `https://deleteexif.com/remove-exif-data-mac/` | `How to Remove EXIF Data on Mac - macOS Photo Privacy Guide & Tool` | Desktop OS guide (`remove exif data mac`, `macos photo metadata remover`, `strip exif preview mac`) | Live (Browser tool + Preview guide) |
| **About** | `https://deleteexif.com/about/` | `About DeleteEXIF – Cybersecurity, E-E-A-T & Privacy Standards` | Brand trust & E-E-A-T | Live |
| **Privacy Policy** | `https://deleteexif.com/privacy/` | `Privacy Policy – DeleteEXIF 100% Client-Side Privacy Guarantee` | Zero-upload/GDPR/CCPA compliance | Live |
| **Terms of Service** | `https://deleteexif.com/terms/` | `Terms of Service – DeleteEXIF` | Legal terms & trademark disclaimers | Live |
| **Contact** | `https://deleteexif.com/contact/` | `Contact Us | DeleteEXIF` | Support & security disclosures (`hello@deleteexif.com`) | Live (`/api/contact.php`) |

### 4.2 Internal Linking Architecture (Verified)
- **Header (`components/Header.tsx`):** Brand logo -> Home; links to `/remove-gps-location-from-photo/`, `/view-exif-data-online/`, `/bulk-exif-remover/`, `/about/`, (plus `/contact/` in mobile drawer) and 26-language switcher dropdown.
- **Tool Banner (`components/ExifRemoverTool.tsx`):** Contextual CTA links to `/bulk-exif-remover/`.
- **Pillar Pages (`components/PillarPageView.tsx`):** Breadcrumb -> Home; "Related Tools Cluster" links to `/remove-gps-location-from-photo/`, `/remove-metadata-from-jpeg/`, `/remove-metadata-from-png/`, `/remove-metadata-from-heic/`, `/bulk-exif-remover/`.
- **Footer (`components/Footer.tsx`):** Links to all 15 pillar slugs (8 under Core Tools, 7 under Supported Formats), all 4 legal pages (`/about/`, `/privacy/`, `/terms/`, `/contact/`), 9 social/community profiles, all 26 language home/tool equivalents, and `https://growautoai.com`.

---

## 5. Brand, Visual & Image Guidelines

### 5.1 Brand Color Palette (Verified in `tailwind.config.js`, `manifest.json`, `layout.tsx`, `icon.svg`)
| Token / Role | Hex Code | Usage |
|---|---|---|
| **Primary Action Blue** | `#2563EB` / `#1D4ED8` | Primary CTAs, `meta theme-color`, PWA manifest `theme_color`, SVG icon background gradient |
| **Tailwind Brand Blue** | `#1b63cd` | `colors.brand.blue` in `tailwind.config.js` |
| **Tailwind Brand Dark Blue** | `#14456c` | `colors.brand.darkblue` in `tailwind.config.js` |
| **Tailwind Brand Green** | `#1b8c1d` | `colors.brand.green` in `tailwind.config.js` |
| **Privacy / Success Emerald** | `#10B981` / `#059669` | Verified Clean badges, lossless shield slash in `icon.svg`, privacy guarantees |
| **Dark Slate Canvas** | `#0B1120` / `#0F172A` | PWA `background_color`, dark mode backgrounds, footer (`bg-slate-950`) |
| **Alert / GPS Risk Red** | `#EF4444` | GPS risk indicator & crossed-out pin in `icon.svg` |
| **Accent Sky / BMC** | `#38BDF8` / `#5F7FFF` | Camera lens highlight (`icon.svg`), Buy Me A Coffee widget (`#5F7FFF`) |
| **Black** | `#000000` | `colors.brand.black` in `tailwind.config.js` |

### 5.2 Visual & Logo Assets (`public/`)
- **Primary Logo:** `/logo.png` (rendered on white/light pill `bg-white/95 rounded-xl` when placed on dark backgrounds in `Header.tsx` and `Footer.tsx`).
- **Social Open Graph / Twitter Card:** `/og-image.png` (`1200×630` declared in `app/layout.tsx`).
- **App / Vector Icons:** `/icon.svg` (blue gradient rounded square + dark shield + white camera + green diagonal privacy slash + red crossed-out GPS badge), `/favicon.ico`, `/apple-touch-icon.png` (180×180), `/icon-192.png`, `/icon-512.png`, `/maskable-icon.png`.
- **Locale Flags:** `/flags/{locale}.svg` for all 26 locales.

### 5.3 Visual Content & Tone Guidelines
- **Tone:** Technical, transparent, privacy-first, helpful, zero-hype, anti-scareware.
- **Visual Metaphors:** Camera lens/shield, GPS pin crossed out, before/after metadata audit comparison, "In-Browser RAM vs. Cloud Server Upload" diagrams.
- **Forbidden Claims:** Never claim server-side speedups, never claim AI watermarking removal guarantees where not tested, never use fake "Download" buttons or deceptive claims.

---

## 6. SEO, Keywords, Technical Issues & Content Gaps

### 6.1 Keyword Intelligence Summary (Verified from `docs/keyword-database.md` & `GSC_QUERIES_ANALYSIS.md`)
- **High-Volume Tier (Google Keyword Planner, 10K–100K/mo, +900% YoY, Low Comp):** `clear metadata from photo`, `delete image metadata`, `delete metadata from photo`, `remove image metadata`, `remove metadata from pictures`, `photo metadata remover`, `picture metadata remover`, `strip metadata from photo`.
- **Mid-Volume Tier (1K–10K/mo):** `delete exif` (+900%), `remove metadata online` (+900%), `erase exif data`, `exif data remover`, `exif remove` (+900%), `exif data delete`.
- **Observed Live Search Traction (Baseline Oct–Nov 2026 Audits):**
  - **Google Search Console (`2026-09-30` to `2026-11-09`, 0 clicks reported in snapshot):** Strongest impression clusters were **Core EXIF removal** (`exif data remover` 15, `remove exif data` 11, `exif remove` 10, `delete exif` 8, `remove exif` 8), **GPS removal** (`remove gps location from photo` 14, `how to remove geotag from photo` 3, `remove gps from photo` 3), **Video metadata** (`video metadata remover` 10, `remove metadata video` 9, `remove metadata from video` 8, `remove video metadata` 5), and **International queries** (`удалить exif онлайн` 5 in RU, `remover metadados webp` 2 in PT).
  - **Bing Webmaster (`BING_QUERY_ANALYSIS.md`, audit `2026-11-11`):** Page-1 average positions (`5.0`–`8.0`) on `online exif remover` (6 imp, pos 8), `exif remover web service` (2 imp, pos 5), `jpeg without exif header` (1 imp, pos 5), `macos preview remove exif metadata export` (1 imp, pos 6), and competitor terms (`batchphoto exif remover`, `rockimg exif remover`).
  - **Yandex Webmaster (`YANDEX_ANALYSIS.md`, Oct 2026 logs):** Heavy crawling across `zh`, `vi`, `ko`, `ja`, `ru`, `pt`, `es`, `ar`, `tr`, `id`, `en` — top crawled slugs were `remove-gps-location-from-photo`, `remove-metadata-from-webp`, `bulk-exif-remover`, `view-exif-data-online`, `remove-metadata-from-pdf`.

### 6.2 Verified Technical SEO Defects & Content Gaps (Opportunities)
1. **Critical `.htaccess` Redirect Misconfiguration (Lines 85–111):** 97 legacy image/EXIF slugs (including `exif-remover`, `exif-data-remover`, `photo-metadata-remover`, `remove-exif`, `remove-image-metadata`, `android-exif-remover`, `exif-remover-mac`, `remove-metadata-from-avif`, `remove-metadata-from-tiff`) currently `301` redirect to `/remove-metadata-from-video/` instead of `/remove-exif-data/` (or their matching Android/Mac/Image pillars). Fixing this in code/server will stop sending image-intent equity to the video page.
2. **Cloudflare Bot Challenge on `/id/` (from `YANDEX_ANALYSIS.md`):** Yandex indexed `"One moment, please..."` on `/id/`, indicating WAF/Bot Fight Mode challenged the search crawler.
3. **JSON-LD `sameAs` Completeness (`app/layout.tsx`):** `Footer.tsx` lists **Pinterest**, **Facebook**, and **Quora**, which are missing from `Organization.sameAs` in `app/layout.tsx`.
4. **Missing Dedicated OS / Editorial Content Hubs:**
   - No live dedicated pillar pages for **Windows** (`/remove-exif-data-windows/`), **iPhone/iOS** (`/remove-exif-data-iphone/`), or **Linux** (`/remove-exif-data-linux/`), despite keyword demand and documentation plans.
   - No `/blog/` or `/guides/` section for long-tail informational/educational content (e.g., marketplace safety, AI prompt privacy, C2PA explainers, Discord/AirDrop/WhatsApp metadata behavior).
5. **High-Demand Unfinished Format Engines:** GSC shows real impression demand for video metadata removal (`remove-metadata-from-video`), and pillar pages exist for Video and RAW, yet client-side binary engines for MP4/MOV and DNG/CR2/NEF/ARW are not built yet. **Do not run promotional campaigns promising live video/RAW stripping until engineering ships those parsers.**

---

## 7. Search Performance Data & Reporting Protocol

All future search exports and period comparisons must use the `marketing-data/` folder structure:

```text
marketing-data/
├── google-search-console/   # Raw GSC exports + period reports (YYYY/YYYY-MM/ or YYYY/YYYY-Q#/)
├── bing-webmaster/          # Raw Bing Webmaster exports + period reports
├── yandex-webmaster/        # Raw Yandex Webmaster exports + period reports
├── monthly-reports/         # Cross-engine MoM synthesis (YYYY/YYYY-MM/)
└── quarterly-reports/       # Cross-engine QoQ synthesis (YYYY/YYYY-Q#/)
```

### Mandatory Rules for Future AI Agents
- **Timezone:** Record all report generation dates and logs in **`Asia/Kolkata` (IST, UTC+05:30)**.
- **Originals Untouched:** Never modify, overwrite, or delete original exported CSV/XLSX/PDF files.
- **No Unverified Period Assignment:** Always extract exact start/end dates from the export. If unclear, ask the user before filing into `YYYY/YYYY-MM/` or `YYYY/YYYY-Q#/`.
- **Deduplication:** Check filename, checksum, and date window before saving; never duplicate identical exports.
- **Strict Separation & Fair Comparisons:** Keep Google, Bing, and Yandex data separate; never compare mismatched date windows or incompatible metrics (e.g., Yandex crawl logs vs. GSC search impressions).
- **Evidence Tagging:** Clearly label **Actual Data** (directly from export), **Calculated Insights** (CTR deltas, MoM/QoQ % change, impression-weighted position), and **Assumptions / Hypotheses**.
- **Pre-Existing Root Audits (Preserved):** `GSC_QUERIES_ANALYSIS.md`, `GSC_AUDIT_ANALYSIS.md`, `BING_QUERY_ANALYSIS.md`, and `YANDEX_ANALYSIS.md` at the repository root remain untouched as pre-existing `2026-11-11` baseline references.

---

## 8. Social Media Marketing Intelligence

### 8.1 Existing Official Profiles (Verified in `components/Footer.tsx` & `app/layout.tsx`)
- **LinkedIn:** `https://www.linkedin.com/company/deleteexif/`
- **Pinterest:** `https://www.pinterest.com/deleteexif/`
- **Facebook:** `https://www.facebook.com/deleteexif/`
- **Dev.to:** `https://dev.to/deleteexif`
- **Medium:** `https://medium.com/@deleteexif`
- **Reddit:** `https://www.reddit.com/user/deleteexif/`
- **Quora:** `https://www.quora.com/profile/Deleteexif`
- **Trustpilot:** `https://www.trustpilot.com/review/deleteexif.com`
- **ProductHunt:** `https://www.producthunt.com/@deleteexif`
- **Not yet verified / no official handle linked in codebase:** **X (Twitter)**, **Instagram**, **YouTube**, **TikTok** (treat handles for these 4 as unverified until user provides them).

### 8.2 Platform Selection & Strategic Fit Matrix

| Platform | Priority / Fit | Target Audience on Platform | Best Content Formats | Primary Destination URLs |
|---|---|---|---|---|
| **Reddit** | **Tier 1 (High Fit)** | Privacy advocates (`r/privacy`), photographers, marketplace sellers, AI art creators (follow strict subreddit self-promo rules — value-first, non-spammy replies & guides) | Problem/solution explanations, binary vs. canvas comparisons, local-RAM privacy breakdowns | `/`, `/remove-gps-location-from-photo/`, `/remove-metadata-from-png/` |
| **YouTube** | **Tier 1 (High Fit — Account Unverified)** | Everyday users, Android/Mac users, photographers, AI creators searching "how to remove EXIF/GPS" | 60s Shorts (screen recordings showing `Ctrl+V` + Privacy Audit), 3–5 min tutorials (Mac Preview vs. browser, AI prompt stripping) | `/remove-exif-data/`, `/remove-exif-data-mac/`, `/remove-exif-data-android/` |
| **Pinterest** | **Tier 1 (Existing Profile)** | Everyday smartphone users, DIY sellers, bloggers, photographers saving privacy checklists | Vertical infographics ("5 Hidden Things Inside Your Photo", "Marketplace Photo Safety Checklist"), step-by-step pins | `/clear-metadata-from-photo/`, `/remove-gps-location-from-photo/`, `/bulk-exif-remover/` |
| **Dev.to** | **Tier 1 (Existing Profile)** | Web developers, frontend engineers, privacy/security engineers | Technical deep-dives ("Stripping JPEG APP1 & PNG tEXt Chunks in Pure TypeScript Without Canvas Loss", "Core Web Vitals & Image Header Bloat") | `/delete-image-metadata/`, `/remove-metadata-from-jpeg/`, `/remove-metadata-from-webp/` |
| **Medium** | **Tier 1 (Existing Profile)** | Broader tech/privacy readers, journalists, legal/compliance professionals | Long-form case studies (OSINT/geotag risks, PDF metadata leaks in legal/academic docs, C2PA/AI metadata) | `/remove-metadata-from-pdf/`, `/remove-gps-location-from-photo/`, `/about/` |
| **Quora** | **Tier 2 (Existing Profile)** | High-intent question askers ("Does WhatsApp/Discord/AirDrop strip EXIF?", "How to check if a photo has GPS?") | Direct, objective answers with exact verification steps and tool link where helpful | `/view-exif-data-online/`, `/remove-gps-location-from-photo/` |
| **LinkedIn** | **Tier 2 (Existing Profile)** | Legal, HR, corporate security, agencies, photographers, web teams | Document/PDF leak awareness carousels, corporate OSINT hygiene posts, bulk workflow productivity posts | `/remove-metadata-from-pdf/`, `/bulk-exif-remover/`, `/delete-image-metadata/` |
| **Instagram** | **Tier 2 (Account Unverified)** | Marketplace sellers, creators, travelers, everyday iPhone/Android users | Carousels ("Do Social Apps Strip Your Location?"), 30s Reels demonstrating live GPS audit & wipe | `/remove-gps-location-from-photo/`, `/clear-metadata-from-photo/`, `/remove-metadata-from-heic/` |
| **TikTok** | **Tier 2 (Account Unverified)** | Mobile-first Gen-Z/millennial creators, marketplace sellers, privacy learners | Fast problem/solution hooks ("Stop sending your home address via AirDrop/Discord"), live screen demos | `/remove-gps-location-from-photo/`, `/remove-exif-data-android/` |
| **X (Twitter)** | **Tier 2 (Account Unverified)** | OSINT, infosec, indie hackers, AI art & web-perf communities | Short threads (e.g., "How Stable Diffusion PNGs leak prompts" or "JPEG binary stripping vs. Canvas"), quick demos | `/remove-metadata-from-png/`, `/view-exif-data-online/`, `/` |
| **Facebook** | **Tier 3 (Existing Profile)** | Marketplace sellers (Facebook Marketplace), community/photography groups | Marketplace safety reminders, tutorial video shares, infographic posts | `/clear-metadata-from-photo/`, `/remove-gps-location-from-photo/` |

### 8.3 Content Ideas Connected Strictly to Verified Live Pages
1. **Interactive Privacy Audit Demo (Video / Reel / Short):** Drop a smartphone photo into `https://deleteexif.com/view-exif-data-online/`, expand the Before & After Privacy Audit drawer showing GPS coordinates + device model, then download the cleaned copy and re-upload to show the green **Verified Clean** badge.
2. **Marketplace Seller Checklist (Pinterest Pin / Instagram Carousel):** *"Before You Post on eBay, Craigslist, or Facebook Marketplace"* -> Why direct photos/AirDrop/Discord preserve GPS -> Clean up to dozens of photos in 1 click to ZIP via `https://deleteexif.com/bulk-exif-remover/`.
3. **AI Creator Prompt Protection (Dev.to / X / Medium):** *"Your PNGs Might Be Leaking Your Stable Diffusion / ComfyUI Prompts & Seeds"* -> How `tEXt` and `iTXt` chunks store prompt strings -> Clean losslessly with alpha transparency intact at `https://deleteexif.com/remove-metadata-from-png/`.
4. **Lossless Binary vs. Canvas Recompression Explainer (Dev.to / LinkedIn / Infographic):** Visual breakdown of why JPEG binary `APP1` slicing (`0xFFD8`–`0xFFDA`) preserves 100% pixel sharpness vs. `<canvas>` re-encoding -> `https://deleteexif.com/remove-metadata-from-jpeg/`.
5. **Corporate & Legal PDF Hygiene (LinkedIn Carousel / Medium):** *"Redacted PDFs Still Leak Author Names, Software, and XMP Timestamps"* -> Client-side Info dictionary & XMP sanitization without uploading confidential contracts -> `https://deleteexif.com/remove-metadata-from-pdf/`.
6. **Web Performance / Core Web Vitals Angle (Dev.to / X):** *"Trim 2KB–64KB of Dead XMP/ICC Header Weight from JPEG, PNG, and WebP Assets"* -> `https://deleteexif.com/delete-image-metadata/` & `https://deleteexif.com/remove-metadata-from-webp/`.
7. **Platform How-To Comparisons (YouTube / Quora / TikTok):**
   - *"macOS Preview Shows EXIF — Here's How to Strip All Camera & GPS Tags in Safari"* -> `https://deleteexif.com/remove-exif-data-mac/`
   - *"How to Clean Existing Android Gallery Photos Without Installing Spyware Apps"* -> `https://deleteexif.com/remove-exif-data-android/`
8. **International / 26-Language Reach:** Leverage localized landing pages (e.g., `/es/`, `/pt/`, `/ru/`, `/de/`, `/fr/`, `/hi/`, `/ja/`) for region-specific privacy posts where GSC/Yandex show organic pull.

---

## 9. Verified vs. Unverified Information Ledger

### Verified in Local Codebase
- Public brand (`DeleteEXIF`), domain (`https://deleteexif.com`), contact (`hello@deleteexif.com`), parent link (`https://growautoai.com`).
- Tech stack: Next.js 14.2.14 (`output: 'export'`, `trailingSlash: true`), React 18, Tailwind CSS 3.4, Lucide icons, TypeScript, static PHP contact handler (`/api/contact.php`).
- 26 locales in `i18n-config.ts`, 15 pillar slugs in `lib/pillarContent.ts`, 4 legal pages, 420 canonical URLs in `public/sitemap.xml`.
- Lossless binary stripping for JPEG, PNG, WebP; offset-preserving sanitization for PDF; `<canvas>` fallback for TIFF/browser-renderable images; AI/C2PA detection; client-side ZIP export; offline PWA (`sw.js`).
- Brand hex colors (`#1b8c1d`, `#14456c`, `#1b63cd`, `#000000`, `#2563EB`, `#0B1120`, `#10B981`) and `public/` assets (`logo.png`, `og-image.png`, `icon.svg`, etc.).
- 9 footer social/community URLs (LinkedIn, Pinterest, Facebook, Dev.to, Medium, Reddit, Quora, Trustpilot, ProductHunt).
- Analytics & support tags in `app/layout.tsx`: GA4 `G-C3JZMF4XN3`, Buy Me A Coffee `rajeshrshif`, Yandex verification `89a48cfa68ba0c57`.

### Unverified / Missing / Discrepancies to Respect
- **Video & RAW Stripping Engines:** `/remove-metadata-from-video/` and `/remove-metadata-from-raw-images/` pages are live, but binary stripping for MP4/MOV/CR2/NEF/ARW/DNG is **not implemented** in `lib/metadataEngine.ts`.
- **Word/Excel Support:** Claimed in `README.md`, **not implemented** in app code.
- **Unbuilt UI Spec Items:** URL upload tab, `Ctrl+K` quick search, metadata category filter tabs, interactive map widget, and "GPS-only removal mode" from `docs/feature-and-ui-specs.md` are **not present** in `ExifRemoverTool.tsx`.
- **Batch Limit Discrepancy:** Code allows `100` files (`ExifRemoverTool.tsx:67`), while pillar text says `20` files.
- **Unverified Social Handles:** Official account URLs for **X (Twitter)**, **Instagram**, **YouTube**, and **TikTok** are not present in code.
- **AdSense Status:** Mentioned in `privacy/page.tsx`, no active AdSense script found in `app/layout.tsx`.
- **Raw Search Export Files:** Pre-existing `.md` audits exist at root (`2026-11-11`), but raw CSV/XLSX/PDF exports are not stored yet, and `BING_QUERY_ANALYSIS.md` lacks explicit start/end dates.
- **Live Server Behavior:** Whether `.htaccess` redirects and Cloudflare WAF rules are deployed/updated on production cannot be verified from local files alone.
