# MARKETING MASTER CONTEXT

**Document Purpose:** Canonical marketing, SEO, product, brand, and search-analytics intelligence file for AI agents (including OpenAI Codex and automated marketing workflows) operating on this project without needing to re-read the application source code.  
**Generated On:** `2026-12-03 21:41 IST (Asia/Kolkata)`  
**Timezone Standard:** `Asia/Kolkata` (`IST`, UTC+05:30)  
**Verification Basis:** Direct inspection of the local repository source code, configuration files, i18n data, sitemaps, and existing documentation on `2026-12-03`.  
**Strict Accuracy Policy:** Every fact below distinguishes between **Verified in Codebase**, **Pre-Existing Historical Snapshot (`SEO_RESEARCH_AND_GSC_DATA.md`)**, and **Unverified / Incomplete / Missing**. Never invent features, statistics, or claims, and never promote incomplete features as live.

---

## 1. Project & Brand Identity (Verified)

| Attribute | Verified Value | Source / Notes |
|---|---|---|
| **Public Brand Name** | **MergePDFFilesFree** / **MergePDFFilesFree.com** | `src/components/StructuredData.tsx`, `src/components/Footer.tsx`, `src/lib/metadata.ts` |
| **PWA Short Name** | `MergePDF` | `public/manifest.json` |
| **Official Website URL** | `https://mergepdffilesfree.com/` | Canonical non-`www` HTTPS; `www.mergepdffilesfree.com` 301-redirects to apex domain via `public/.htaccess` |
| **Contact & Support Email** | `hello@mergepdffilesfree.com` | `src/app/[lang]/contact/page.tsx`, `src/components/StructuredData.tsx`, `src/lib/send-mail.ts` |
| **Founder** | **Rajesh Rajput** (Principal Web Architect & Founder; 13+ years web engineering experience) | `src/app/[lang]/about-us/page.tsx` (`AboutPage` JSON-LD), `src/data/articles.ts` |
| **Parent Organization** | **GrowAutoAI** (`https://growautoai.com/`) | Verified in `StructuredData.tsx` (`parentOrganization`), `Footer.tsx` (`Powered by GrowAutoAI`), `about-us/page.tsx`, and `SEO_RESEARCH_AND_GSC_DATA.md` (10 referring pages) |
| **Product Category** | Privacy-First, 100% Client-Side In-Browser PDF Utilities Suite (PWA) | `public/llms.txt`, `public/manifest.json`, `public/sw.js` |
| **Pricing Model** | 100% Free (`$0.00` Offer schema), no signup, no subscriptions, no watermarks | `StructuredData.tsx`, `terms-of-service/page.tsx`, `faq/page.tsx` |
| **Monetization / Support Infrastructure** | 1) Google AdSense slot components (`AdPlaceholder.tsx`) — **currently disabled in code** (`return null`)<br>2) Buy Me a Coffee widget (`data-id="rajeshrshif"`) in `src/app/layout.tsx`<br>3) Brand/engineering portfolio tie-in to parent agency GrowAutoAI | `src/components/AdPlaceholder.tsx`, `src/app/layout.tsx`, `src/app/[lang]/cookies/page.tsx` |
| **Analytics & Webmaster Verification** | - Google Analytics 4 (`gtag.js`): `G-6PJK9T723B` (live domain only)<br>- Google Search Console meta tag: `4EIlfqax3HIo9JKBCo_neKwPcXw7oE-wqrXu6CiT6JY`<br>- Yandex Webmaster meta tag: `54018f59cc205bec`<br>- Bing Webmaster verification: **Not present in codebase** | `src/app/layout.tsx`, `src/lib/metadata.ts` |

### 1.1 Verified Official Social & Directory Profiles (`src/lib/site-config.ts` & `src/components/Footer.tsx`)

| Platform | Verified URL | Linked in Footer & Schema? |
|---|---|---|
| **LinkedIn** | `https://www.linkedin.com/company/mergepdffilesfree/` | Yes (`Footer` + `organizationSameAs`) |
| **Pinterest** | `https://www.pinterest.com/mergepdffilesfree/` | Yes (`Footer` + `organizationSameAs`) |
| **Facebook** | `https://www.facebook.com/mergepdffilesfree/` | Yes (`Footer` + `organizationSameAs`) |
| **Dev.to** | `https://dev.to/mergepdffilesfree` | Yes (`Footer` + `organizationSameAs`) |
| **Medium** | `https://medium.com/@mergepdffilesfree` | Yes (`Footer` + `organizationSameAs`) |
| **Reddit** | `https://www.reddit.com/user/mergepdffilesfree/` | Yes (`Footer` + `organizationSameAs`) |
| **Quora** | `https://www.quora.com/profile/Mergepdffilesfree` | Yes (`Footer` + `organizationSameAs`) |
| **Trustpilot** | `https://trustpilot.com/review/mergepdffilesfree.com` | Yes (`Footer` + `organizationSameAs`) |
| **Product Hunt** | `https://www.producthunt.com/@mergepdffilesfree` | Yes (`Footer` + `organizationSameAs`) |
| **X (Twitter), Instagram, YouTube, TikTok** | **No profile URLs in codebase** | **Unverified / Not yet linked in `site-config.ts`** |

---

## 2. Core Value Proposition, Architecture & Verified Limitations

### 2.1 How the Platform Works
- **Tech Stack:** Static-exported **Next.js 14** (`output: 'export'`, `trailingSlash: true`), React 18, TypeScript, Tailwind CSS, `pdf-lib` (`^1.17.1`), `jszip` (`^3.10.2`), Mozilla `pdf.js` (`public/vendor/pdfjs/`), `Tesseract.js` (`public/vendor/tesseract/` + jsDelivr CDN worker/core fallback for OCR), `sonner`, and Service Worker PWA (`public/sw.js`).
- **Execution Pipeline:**
  1. Files are read directly into local browser RAM via HTML5 File API (`ArrayBuffer`).
  2. Client-side JavaScript / WebAssembly libraries manipulate PDF structures, pages, images, or OCR locally inside the browser sandbox—**0 bytes of user documents are uploaded to any server**.
  3. Output is downloaded via local `Blob` URLs (`URL.createObjectURL`), and memory references are released via `URL.revokeObjectURL()`.
- **Offline / PWA Capability:** `public/manifest.json` + `public/sw.js` cache core shell assets and visited pages so cached tools work offline.
- **Global Localization:** **26 languages** (`en` at root `/`, plus 25 localized subdirectories: `es`, `pt`, `id`, `ar` [RTL], `fr`, `de`, `ja`, `ru`, `tr`, `vi`, `th`, `it`, `ko`, `pl`, `nl`, `sv`, `zh`, `zh-tw`, `bg`, `ca`, `el`, `hi`, `ms`, `uk`, `sw`).

### 2.2 Verified Limits & Marketing Accuracy Guardrails
1. **200 MB Browser RAM Safety Threshold (Verified in Code):**
   - `MergePdfTool.tsx`, `SplitPdfTool.tsx`, `CompressPdfTool.tsx`, `JpgToPdfTool.tsx`, `RotatePdfTool.tsx`, and `GenericToolScreen.tsx` enforce a **`200 MB` (`200 * 1024 * 1024` bytes)** client-side limit per file or batch to prevent browser tab OOM crashes.
   - *Marketing rule:* Promote **"no daily task limits, no paywalls, no watermarks, and no server upload limits"**, and when asked about file size, disclose the **`200 MB` browser RAM safety threshold** (do not falsely promise multi-gigabyte browser processing).
2. **Incomplete Tool Handlers — DO NOT Promote Unfinished Capabilities as Live:**
   Inspecting `src/components/GenericToolScreen.tsx` revealed that while **24 tools** appear in `src/tools/registry.ts` and `public/sitemap.xml`, **5 tools** currently have incomplete or placeholder execution branches:
   - **`protect-pdf` (`/protect-pdf/`):** UI accepts a password, but `handleExecute` only modifies PDF Title (`(Protected)`) and Producer (`MergePDFFilesFree Encrypted`) via `pdf-lib` **without applying actual AES/RC4 password encryption**. *Do NOT advertise AES encryption on `/protect-pdf/` until encryption is implemented.*
   - **`pdf-to-jpg` (`/pdf-to-jpg/`):** Route and UI exist, but `handleExecute` falls through to the generic `else` branch and re-saves a `.pdf` instead of exporting `.jpg` images.
   - **`pdf-to-png` (`/pdf-to-png/`):** Route and UI exist, but `handleExecute` falls through to the generic `else` branch and re-saves a `.pdf` instead of exporting `.png` images.
   - **`grayscale-pdf` (`/grayscale-pdf/`):** Route and UI exist, but `handleExecute` falls through to the generic `else` branch without converting pages to monochrome grayscale.
   - **`invert-pdf` (`/invert-pdf/`):** Route and UI exist, but `handleExecute` falls through to the generic `else` branch without inverting PDF colors for dark mode.
3. **Unverified Structured Data Rating:**
   - `StructuredData.tsx` emits a default `aggregateRating` of `4.9` (`reviewCount: "1450"`). This count is **not verified** against Trustpilot or external review data in the repository. **Never cite "1,450+ reviews" or "4.9/5 rating" in marketing copy** unless verified externally.
4. **Contact Form on Static Hosting:**
   - `src/app/api/contact/route.ts` uses Next.js API routes (which do not run under `output: 'export'` static hosting), alongside `public/send-mail.php` for cPanel/Apache PHP hosting and `mailto:` fallback in `ContactForm.tsx`.

---

## 3. Complete Inventory of Live Tools, Public Pages & URLs

### 3.1 PDF Tools Suite (`24` Tools Across `5` Categories)

All 24 tool URLs exist at root English (`https://mergepdffilesfree.com/<slug>/`) and across all 25 localized prefixes (`https://mergepdffilesfree.com/<lang>/<slug>/`), except Merge PDF which lives at `/` (and `/<lang>/`), with `/merge-pdf/` 301-redirected/noindexed to canonical `/`.

#### Category 1: Organize PDF (`7` Tools)
| Tool | Canonical English URL | Implementation Status | How It Actually Works (Verified in Code) | Primary User Benefit |
|---|---|---|---|---|
| **Merge PDF** *(Flagship)* | `/` *(alias `/merge-pdf/` 301→`/`)* | **Fully Live** (`MergePdfTool.tsx`) | Multi-file upload/drop, grid or list view with thumbnails, reorder up/down, combines pages via `pdf-lib` `copyPages` into `merged_mergepdffilesfree.pdf` (200 MB batch limit). | Combine contracts, invoices, or study packets in seconds without server uploads. |
| **Split PDF** | `/split-pdf/` | **Fully Live** (`SplitPdfTool.tsx`) | Loads PDF via `pdf-lib`; 3 modes: custom/fixed page ranges (merge ranges or separate), visual page extraction, or split all pages into individual PDFs packaged as a ZIP via `jszip`. | Extract exact pages or burst large documents cleanly offline/in-browser. |
| **Rotate PDF** | `/rotate-pdf/` | **Fully Live** (`RotatePdfTool.tsx`) | Visual page previews with global or per-page 90°/180°/270° rotation saved permanently via `pdf-lib`. | Fix sideways scanned receipts, forms, or landscape slides permanently. |
| **Delete PDF Pages** | `/delete-pdf-pages/` | **Fully Live** (`GenericToolScreen.tsx`) | Visual page grid selection or range input; removes selected pages (guards against deleting all pages) and copies remaining pages cleanly. | Strip blank, cover, or confidential pages before sharing. |
| **Extract PDF Pages** | `/extract-pdf-pages/` | **Fully Live** (`GenericToolScreen.tsx`) | Visual page selection or range input; isolates selected pages into a new clean PDF. | Pull receipts, chapters, or signature pages into a standalone file. |
| **Organize PDF** | `/organize-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Visual page card list supporting custom page reordering and per-page rotation, then rebuilds the PDF. | Re-sequence multi-page packets visually without desktop software. |
| **Crop PDF** | `/crop-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Trims page `CropBox` margins using presets (`5mm`, `10mm`, `20mm`) or custom top/right/bottom/left mm values across all pages. | Remove excess white borders for tablets, e-readers, and clean printing. |

#### Category 2: Convert to PDF (`3` Tools)
| Tool | Canonical English URL | Implementation Status | How It Actually Works (Verified in Code) | Primary User Benefit |
|---|---|---|---|---|
| **JPG to PDF** | `/jpg-to-pdf/` | **Fully Live** (`JpgToPdfTool.tsx`) | Multi-image upload (JPG, JPEG, PNG, WebP), reorder up/down, magnifier modal inspection, orientation (`auto`, `portrait`, `landscape`), margins (`none`, `small`, `normal`), embeds into PDF via `pdf-lib` (200 MB batch limit). | Turn photos, receipts, and mobile scans into clean, ordered PDF packets. |
| **PNG to PDF** | `/png-to-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Embeds PNG (or fallback JPG) image directly into a single-page PDF matching exact pixel dimensions. | Convert transparent graphics, screenshots, or diagrams to PDF cleanly. |
| **TXT to PDF** | `/txt-to-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Reads `.txt` file, wraps words cleanly onto A4 pages (`595.28 × 841.89 pt`) with choice of `Helvetica`, `Courier`, or `TimesRoman` and font size (`9pt`, `11pt`, `14pt`). | Convert plain text notes, logs, or scripts into printable formatted PDFs. |

#### Category 3: Convert from PDF (`3` Tools)
| Tool | Canonical English URL | Implementation Status | How It Actually Works (Verified in Code) | Primary User Benefit |
|---|---|---|---|---|
| **PDF to JPG** | `/pdf-to-jpg/` | **Incomplete Handler** ⚠️ | UI & route exist; `GenericToolScreen.tsx` currently falls through to generic PDF save instead of JPG image export. | *Hold promotional campaigns until image export is implemented.* |
| **PDF to PNG** | `/pdf-to-png/` | **Incomplete Handler** ⚠️ | UI & route exist; `GenericToolScreen.tsx` currently falls through to generic PDF save instead of PNG image export. | *Hold promotional campaigns until PNG export is implemented.* |
| **PDF to Text** | `/pdf-to-txt/` | **Fully Live** (`GenericToolScreen.tsx` + `pdfOcr.ts`) | Extracts digital text via Mozilla `pdf.js`; includes **client-side AI OCR via `Tesseract.js`** (`auto`, `always`, `never` modes; multi-language OCR e.g. `eng+guj+hin`) for scanned pages/camera photos, plus live copyable preview & `.txt` download. | Extract editable text from both digital PDFs and scanned paper/camera PDFs privately. |

#### Category 4: Security & Sign (`4` Tools)
| Tool | Canonical English URL | Implementation Status | How It Actually Works (Verified in Code) | Primary User Benefit |
|---|---|---|---|---|
| **Protect PDF** | `/protect-pdf/` | **Incomplete Encryption** ⚠️ | Collects password in UI, but `pdf-lib` save currently updates Title/Producer metadata only without real PDF encryption. | *Do NOT market as encrypted protection until AES encryption is added.* |
| **Unlock PDF** | `/unlock-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Loads PDF with optional user-provided password / `ignoreEncryption: true` and saves an unlocked copy without permission locks. | Remove known passwords and print/copy restrictions from authorized PDFs. |
| **Watermark PDF** | `/watermark-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Custom text or 1-click presets (`CONFIDENTIAL`, `DRAFT`, `SAMPLE`, `DO NOT COPY`, `ORIGINAL`, `APPROVED`), placement (`Diagonal Center`, `Top Header`, `Bottom Footer`), color (`gray`, `red`, `blue`), opacity (`10–90%`), live visual preview. | Brand drafts or mark confidential documents locally before external sharing. |
| **Sign PDF** | `/sign-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Draw signature on high-DPI pointer canvas (color, stroke width, undo, clear) or type signature (`cursive`, `serif`, `modern`), optional verification date stamp, choose target pages (`first`, `last`, `all`) and corner/center placement. | Sign contracts, NDAs, and forms in-browser without uploading sensitive agreements. |

#### Category 5: Optimize & Edit (`7` Tools)
| Tool | Canonical English URL | Implementation Status | How It Actually Works (Verified in Code) | Primary User Benefit |
|---|---|---|---|---|
| **Compress PDF** | `/compress-pdf/` | **Fully Live** (`CompressPdfTool.tsx`) | Rebuilds PDF pages into a clean `PDFDocument` and saves with `useObjectStreams: true` to optimize internal streams and deduplicate unused objects; shows before/after size & % saved. | Shrink PDF file size for email attachments (20–25 MB) and upload portals (2–10 MB). |
| **Page Numbers** | `/page-numbers-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Adds `Page X of Y` or number-only stamps at `Bottom Right`, `Bottom Center`, or `Top Right`, with optional "skip first page". | Paginate multi-part reports, theses, and legal packets cleanly. |
| **Flatten PDF** | `/flatten-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Executes `doc.getForm().flatten()` to permanently lock interactive AcroForm fields into static page content. | Prevent recipients from altering filled forms, contracts, or checkboxes. |
| **Grayscale PDF** | `/grayscale-pdf/` | **Incomplete Handler** ⚠️ | UI & route exist; `GenericToolScreen.tsx` currently falls through to generic PDF save without grayscale color conversion. | *Hold feature-specific promotion until grayscale rendering is implemented.* |
| **Dark Mode / Invert PDF** | `/invert-pdf/` | **Incomplete Handler** ⚠️ | UI & route exist; `GenericToolScreen.tsx` currently falls through to generic PDF save without color inversion. | *Hold feature-specific promotion until color inversion is implemented.* |
| **Edit Metadata** | `/edit-metadata-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Reads existing Title, Author, Subject, and Keywords and lets users modify or scrub them before saving. | Remove hidden author/device/software metadata leaks before public or legal distribution. |
| **Compare PDF** | `/compare-pdf/` | **Fully Live** (`GenericToolScreen.tsx`) | Loads File A and File B, compares page counts and file sizes, displays findings, and generates a downloadable PDF Comparison Summary Report. | Quickly verify page count and size deltas between two PDF revisions. |

### 3.2 Informational, Solution, Legal & Guide Pages (English-Only Indexed)

Per `src/lib/metadata.ts` and `public/robots.txt`, non-tool informational, solution, legal, and guide pages are **English-only** for indexing (canonicalized to root `/<page>/`; `/*/guides/`, `/*/about-us/`, etc. are blocked in `robots.txt` and 301-redirected in `.htaccess` for legacy prefixes to avoid SpamBrain scaled-content penalties).

| Page Type | URL | Purpose |
|---|---|---|
| **Guides Hub** | `/guides/` | Step-by-step tutorials (Merge, Split, JPG to PDF, Compress) + links to 5 technical articles |
| **Guide 1** | `/guides/the-security-risks-of-cloud-pdf-editors-vs-local-browser-processing/` | Cloud upload risks (TLS termination, server staging, GDPR/HIPAA) vs client-side WebAssembly + comparison table + CTA to `/` |
| **Guide 2** | `/guides/how-webassembly-is-changing-in-browser-document-management/` | WebAssembly, `ArrayBuffer`/`Uint8Array`, zero-copy streams, sandboxing + CTAs to `/`, `/split-pdf/`, `/compress-pdf/` |
| **Guide 3** | `/guides/ultimate-guide-to-securing-sensitive-pdf-documents/` | PDF security practices: encryption, metadata scrubbing (`/edit-metadata-pdf/`), form flattening (`/flatten-pdf/`), watermarks |
| **Guide 4** | `/guides/why-in-browser-pdf-compression-outperforms-server-uploads/` | Flate stream deflation, xref deduplication, vector preservation + CTA to `/compress-pdf/` |
| **Guide 5** | `/guides/complete-guide-to-pdf-metadata-and-digital-privacy/` | `/Info` & XMP metadata leak risks in legal/academic/journalism workflows + CTA to `/edit-metadata-pdf/` |
| **Business Solutions** | `/business/` | Use cases for Legal/Compliance, Accounting/Finance, HR, Sales/Ops; GDPR/CCPA positioning |
| **Education Solutions** | `/education/` | Use cases for Students, Teachers, Thesis/Dissertations, Journals, Chromebooks/School IT |
| **How It Works** | `/how-it-works/` | 3-step local pipeline + comparison table vs traditional cloud converters |
| **Security Architecture** | `/security/` | Zero-transmission execution, ephemeral RAM storage, sandbox isolation, responsible disclosure |
| **About Us** | `/about-us/` | Founder story (Rajesh Rajput, 13+ yrs), GrowAutoAI relationship, 3-step memory architecture |
| **FAQ** | `/faq/` | Free usage, client-side privacy, no watermarks, device compatibility |
| **Contact** | `/contact/` | Support form (`hello@mergepdffilesfree.com`, 24 business hours stated response target) |
| **Legal Pages** | `/privacy-policy/`, `/terms-of-service/` (`/terms/`), `/cookies/`, `/disclaimer/` | Zero-upload privacy policy, GDPR/HIPAA/CCPA alignment, AdSense/localStorage disclosures, AS-IS disclaimer |

### 3.3 Sitemap & Internationalization Footprint (`public/sitemap.xml`)
- **Total Sitemap URLs:** **641 URLs** (verified count in `public/sitemap.xml` via `scripts/generate-sitemap.js`).
  - `41` English root URLs (`1` homepage `/` + `23` tools + `11` trust/policy pages + `6` guides URLs).
  - `600` localized URLs (`25` non-English languages × `24` pages [homepage + `23` tools]).
- **Note on Documentation Discrepancy:** `README.md` still refers to "10 languages" in legacy notes, whereas `src/lib/constants.ts`, `src/data/i18n/*.json` (26 JSON files), and `public/sitemap.xml` actively serve **26 languages**. Also note `public/.htaccess` lines 30 & 42–43 only enumerate 9 language codes (`es|fr|de|it|pt|ru|ja|zh|ar`) for legacy redirect rules rather than all 25 non-English codes.

---

## 4. Target Audience & User Benefits

| Audience Segment | Key Pain Points Solved | Primary Pages / Tools |
|---|---|---|
| **Legal, Finance, Accounting & HR Teams** (`/business/`) | Cannot upload NDAs, contracts, tax returns, payroll, or client PII to third-party cloud servers due to GDPR/HIPAA/confidentiality rules or $15/mo paywalls. | `/`, `/split-pdf/`, `/sign-pdf/`, `/flatten-pdf/`, `/watermark-pdf/`, `/edit-metadata-pdf/`, `/business/`, `/security/` |
| **Students, Teachers & Academic Researchers** (`/education/`) | Portal file size caps (2 MB–10 MB), combining handwritten photo assignments, merging thesis chapters, extracting textbook readings on Chromebooks/iPads with zero budget. | `/jpg-to-pdf/`, `/merge-pdf/` (`/`), `/compress-pdf/`, `/split-pdf/`, `/pdf-to-txt/`, `/page-numbers-pdf/`, `/education/` |
| **Everyday Professionals & Job Seekers** | Combining resumes/certificates, shrinking PDFs for 20–25 MB email limits, rotating upside-down scans, removing blank pages without installing desktop software or creating accounts. | `/`, `/compress-pdf/`, `/rotate-pdf/`, `/delete-pdf-pages/`, `/extract-pdf-pages/`, `/jpg-to-pdf/` |
| **Privacy-First & Tech/Web Enthusiasts** | Skepticism of "we delete files after 1 hour" cloud claims; interest in WebAssembly, offline PWAs, and zero-knowledge client-side architecture. | `/how-it-works/`, `/security/`, `/guides/how-webassembly-is-changing-in-browser-document-management/`, `/guides/the-security-risks-of-cloud-pdf-editors-vs-local-browser-processing/` |

---

## 5. Brand Colors, Typography & Visual Guidelines (Verified)

### 5.1 Color Palette (`tailwind.config.js`, `manifest.json`, `layout.tsx`, `Header.tsx`, `Footer.tsx`)
| Role | Hex / Tailwind Token | Usage |
|---|---|---|
| **Primary Brand Blue** | `#2563eb` (`brand-600`, PWA `theme_color`) | Primary CTAs, active nav states, focus outlines, brand accents |
| **Brand Blue Scale** | `#eff6ff` (`50`), `#dbeafe` (`100`), `#3b82f6` (`500`), `#1d4ed8` (`700`), `#1e3a8a` (`900`) | Hover states, badge backgrounds, subtle cards, gradients |
| **Page Canvas Background** | `#f8fafc` (`slate-50`) / `#ffffff` (`white`) | Main background and content cards |
| **Header Surface** | `#e5e9f0` | Sticky top header bar |
| **Footer Surface** | `#333333` (border `#484848`) | High-contrast dark footer |
| **Primary & Secondary Text** | `#0f172a` (`slate-900`), `#334155` (`slate-700`), `#475569` (`slate-600`) | Headings and body copy |
| **Semantic Accents** | Emerald `#059669` / `#10b981` (Privacy/Ready/Success); Indigo `#4f46e5` (Gradients/Steps); Purple `#9333ea` (`SECURE`/`NEW` badges); Amber `#f59e0b` (`READY` badges) | Status pills, trust badges, workflow step indicators |

### 5.2 Typography
- **Font Stack (`layout.tsx` & `globals.css`):** `"Plus Jakarta Sans"`, `"Noto Sans"`, `"Noto Sans Devanagari"`, `"Noto Sans Arabic"`, `system-ui`, `-apple-system`, `sans-serif`.

### 5.3 Verified Visual Assets (`public/` & `public/images/`)
- **Primary Logo:** `/images/logo.png` (`public/images/logo.png`) — used in Header, Footer, Organization schema, Apple touch icon, and PWA manifest. *(Legacy `/images/logo.svg` 301-redirects to `/images/logo.png`.)*
- **OpenGraph / Social Share Image:** `/images/og-images.png` (`public/images/og-images.png`, configured as `1200×630` in `metadata.ts` and `layout.tsx` for OG and Twitter `summary_large_image`).
- **Favicons:** `/favicon.ico` (`public/favicon.ico`) and `/images/favicon.ico`.
- **Other files on disk (unused in UI/metadata):** `public/images/demo-logo.png`, `public/images/Untitled-1.png`.

### 5.4 Brand Voice & Copy Rules
- **Tone:** Clear, technical-yet-accessible, privacy-first, helpful, zero-hype.
- **Core Differentiator:** **Privacy by architecture, not policy** — *"Your files never leave your browser RAM; 0 bytes uploaded, 0 seconds retention."*
- **Forbidden Claims:** No fabricated user counts, no unverified "4.9/5 from 1,450 reviews", no claiming AES encryption on `/protect-pdf/` or image/grayscale/invert conversion on the 4 incomplete handlers until fixed in code, no spamming.

---

## 6. Website & SEO Intelligence

### 6.1 Page-Wise Metadata & Search Intent (`src/data/i18n/en.json` + `src/lib/metadata.ts`)

| URL | Current Title (`en.json`) | Primary Target Keywords | Search Intent |
|---|---|---|---|
| `/` | `Merge PDF Files Free Online - Zero File Retention (100% Private & Secure)` | `most secure pdf merger with no file retention`, `merge pdf files free`, `combine pdf files`, `pdf joiner`, `merge pdf no upload` | Transactional (Immediate Tool Use + Privacy Differentiator) |
| `/split-pdf/` | `Split PDF Files Instantly - 100% Free & Private \| Separate PDF Documents` | `split pdf online`, `extract pages from pdf`, `pdf cutter`, `separate pdf pages` | Transactional |
| `/compress-pdf/` | `Compress PDF Online Free - Reduce PDF Size (Lossless Quality)` | `compress pdf online`, `reduce pdf size`, `shrink pdf online`, `compress pdf lossless` | Transactional |
| `/jpg-to-pdf/` | `JPG to PDF Converter Online Free - Merge Unlimited Photos (100% Private)` | `jpg to pdf`, `merge jpg to pdf`, `combine images into pdf`, `convert multiple jpg to pdf` | Transactional |
| `/rotate-pdf/` | `Rotate PDF Pages Online Free - 100% Private In-Browser \| MergePDFFilesFree` | `rotate pdf`, `rotate pdf pages`, `permanent pdf rotation` | Transactional |
| `/delete-pdf-pages/` | `Delete PDF Pages Online Free - Remove Blank & Unwanted Sheets` | `delete pdf pages`, `remove pages from pdf`, `delete blank pages from pdf` | Transactional |
| `/extract-pdf-pages/` | `Extract PDF Pages Online Free - Isolate & Save Specific Sheets` | `extract pdf pages`, `extract pages from pdf`, `save specific pages from pdf` | Transactional |
| `/organize-pdf/` | `Organize PDF Pages Online Free - Sort & Reorder In-Browser` | `organize pdf`, `reorder pdf pages`, `rearrange pdf sheets` | Transactional |
| `/crop-pdf/` | `Crop PDF Online Free - Trim White Margins & Adjust Viewport` | `crop pdf`, `trim pdf margins`, `adjust cropbox pdf` | Transactional |
| `/png-to-pdf/` | `PNG to PDF Converter Online Free - Crisp Transparent Graphics` | `png to pdf`, `convert png to pdf`, `transparent png to pdf` | Transactional |
| `/txt-to-pdf/` | `TXT to PDF Converter Online Free - Plain Text to Formatted PDF` | `txt to pdf`, `text to pdf`, `convert notepad to pdf` | Transactional |
| `/pdf-to-txt/` | `PDF to TXT Converter Online Free - Extract Text from PDF` | `pdf to txt`, `extract text from pdf`, `ocr pdf to text` *(Note: OCR feature is live in code via Tesseract.js!)* | Transactional |
| `/unlock-pdf/` | `Unlock PDF Online Free - Remove Password & Restrictions` | `unlock pdf`, `remove password from pdf`, `remove pdf restrictions free` | Transactional |
| `/watermark-pdf/` | `Add Watermark to PDF Online Free - Stamp & Text In-Browser` | `watermark pdf`, `add watermark to pdf`, `confidential stamp pdf` | Transactional |
| `/sign-pdf/` | `Sign PDF Online Free - 100% In-Browser Electronic Signatures` | `sign pdf online free`, `e-sign pdf free`, `draw signature on pdf` | Transactional |
| `/page-numbers-pdf/` | `Add Page Numbers to PDF Online Free - Number PDF Pages` | `add page numbers to pdf`, `number pdf pages`, `paginate pdf online` | Transactional |
| `/flatten-pdf/` | `Flatten PDF Online Free - Flatten AcroForms & Lock Form Fields` | `flatten acroforms`, `flatten pdf`, `lock fillable pdf` | Transactional |
| `/edit-metadata-pdf/` | `Edit PDF Metadata Online Free - Change Title, Author & Keywords` | `edit pdf metadata`, `scrub pdf metadata free`, `remove pdf properties` | Transactional |
| `/compare-pdf/` | `Compare PDF Online Free - Compare Two PDF Files Side-by-Side` | `compare pdf`, `compare two pdfs`, `spot differences in pdf` | Transactional |
| `/guides/` & `/guides/*` | Hub + 5 deep architectural/security guides | `cloud pdf converter security risks`, `webassembly pdf processing`, `in-browser pdf compression`, `pdf metadata privacy` | Informational / Commercial Investigation |
| `/business/`, `/education/` | Enterprise & Academic landing pages | `secure pdf tools for business`, `hipaa gdpr local pdf tools`, `free pdf tools for students` | Commercial / Solution |

### 6.2 Internal Linking Architecture
- **Global Navigation (`Header.tsx`):** Logo -> `/`, 4 flagship tools (`Merge`, `Split`, `JPG to PDF`, `Compress`), Search modal trigger (`⌘K` searching all 24 tools), 26-language switcher.
- **Persistent Left `ToolDock.tsx`:** Collapsible sidebar + modal linking all 24 tools grouped by 5 categories in the active language.
- **Homepage (`src/app/[lang]/page.tsx`):** Popular 4-tool grid + full 24-tool categorized directory + cloud comparison table + FAQs.
- **Tool Pages (`GenericToolScreen.tsx`):** Breadcrumbs + "Related Tools" 6-card cross-link grid prioritizing same-category tools.
- **Footer (`Footer.tsx`):** 4 link columns (`Free Utilities`, `Resources`, `Solutions`, `Legal & Security`) + GrowAutoAI link + 7 social links + Trustpilot & Product Hunt links.
- **Guides (`articles.ts` & `guides/page.tsx`):** Contextual inline links and styled CTA boxes pointing to `/`, `/split-pdf/`, `/compress-pdf/`, `/jpg-to-pdf/`, `/edit-metadata-pdf/`, and `/flatten-pdf/`.

### 6.3 Pre-Existing Historical GSC Snapshot (`SEO_RESEARCH_AND_GSC_DATA.md`, October 2026)
> **Important Classification:** The metrics below come from the pre-existing markdown summary [`SEO_RESEARCH_AND_GSC_DATA.md`](SEO_RESEARCH_AND_GSC_DATA.md) (dated **October 2026**, crawl logs up to **Oct 19, 2026**). Raw CSV exports for that snapshot are **not** in `marketing-data/google-search-console/`, and exact query start/end dates were not explicitly logged in that file. Treat as a historical baseline only; do not blend directly with future monthly/quarterly exports without verifying date-range compatibility.

- **Headline Metrics (Oct 2026 Snapshot):** `4` clicks, `950` impressions, `0.4%` avg CTR, `62.6` avg position, `408` tracked queries, `77` indexed vs `209` not-indexed pages, `3.39K` crawl requests, `309 ms` avg response time, `10` referring pages from `growautoai.com`.
- **High-Impression / Striking-Distance Pages Observed in That Snapshot:**
  - `/jpg-to-pdf/` (`214` impressions, `1` click, `0.47%` CTR, avg pos `77.19`) — #1 impression driver.
  - `/es/jpg-to-pdf/` (`40` impressions, `0` clicks, avg pos `11.78`) — striking distance for Page 1 in Spanish markets.
  - `/` (`33` impressions, `1` click, `3.03%` CTR, avg pos `18.64`) — Page 2 core keyword opportunity.
  - `/fr/split-pdf/` (`76` impressions, `1` click, pos `70.47`); `/it/` (`66` imp); `/it/split-pdf/` (`66` imp); `/es/` (`57` imp); `/fr/` (`57` imp); `/ja/` (`54` imp); `/fr/jpg-to-pdf/` (`50` imp); `/organize-pdf/` (`33` imp).
  - Guides & niche pages already ranking on Page 1 on low volume: `/guides/how-webassembly-is-changing-in-browser-document-management/` (pos `1.00`), `/compress-pdf/` (pos `1.00`), `/sign-pdf/` (pos `2.00`), `/guides/why-in-browser-pdf-compression-outperforms-server-uploads/` (pos `3.67`), `/ru/unlock-pdf/` (pos `4.00`), `/guides/the-security-risks-of-cloud-pdf-editors-vs-local-browser-processing/` (pos `5.00`).
- **Notable Discovery Queries Highlighted in `SEO_RESEARCH_AND_GSC_DATA.md`:**
  - `"most secure pdf merger with no file retention"` (zero-retention differentiator)
  - `"unisci pdf gratis senza limiti"` (Italian free/unlimited demand)
  - `"flatten acroforms"` & `"pdf dark mode converter"` (high-intent niche queries; note `/flatten-pdf/` is fully live, while `/invert-pdf/` needs color-inversion implementation before heavy promotion).

### 6.4 Current SEO Opportunities & Content Gaps (Verified from Codebase + Baseline)
1. **CTR Optimization on High-Impression Tool Pages:** `/jpg-to-pdf/` and localized `/es/jpg-to-pdf/`, `/fr/split-pdf/`, `/it/split-pdf/` show demand; A/B testing sharper value-first meta descriptions (zero upload, instant RAM processing, no watermarks) can improve CTR.
2. **Metadata-Code Alignment Opportunity on `/pdf-to-txt/`:** The tool already includes **client-side AI OCR via Tesseract.js** (supporting scanned PDFs & camera photos, including `eng+guj+hin`), yet `en.json` metadata (`title`, `description`, `keywords`) for `pdf-to-txt` does not mention **OCR / scanned PDF to text**! Adding OCR intent keywords is a pure organic opportunity.
3. **Content Gaps in `/guides/`:** Only 5 articles currently exist, skewed toward architecture/security/compression/metadata. Missing practical, high-intent guides for:
   - *How to convert phone photos (JPG/WebP) to a single PDF for university/job portals* -> `/jpg-to-pdf/`
   - *How to sign a PDF contract privately in your browser (ESIGN/electronic signature workflow)* -> `/sign-pdf/`
   - *How to flatten fillable AcroForm PDFs so contracts cannot be edited* -> `/flatten-pdf/`
   - *How to extract text from scanned PDFs offline/in-browser using OCR* -> `/pdf-to-txt/`
   - *How to split a large PDF into separate pages or a ZIP archive* -> `/split-pdf/`
4. **Missing Bing Webmaster Verification:** Bing Webmaster Tools verification meta tag or `BingSiteAuth.xml` is absent from the repository; adding it will unlock Bing/Yahoo/DuckDuckGo/Copilot search telemetry.
5. **Engineering Blockers Affecting SEO & Marketing:**
   - Complete the 5 incomplete tool handlers (`protect-pdf`, `pdf-to-jpg`, `pdf-to-png`, `grayscale-pdf`, `invert-pdf`) so pages ranking or receiving impressions (like `/invert-pdf/`, `/pdf-to-jpg/`, `/protect-pdf/`) deliver full utility and convert users cleanly.
   - Update `.htaccess` lines 30 & 42–43 to include all 25 non-English language codes (currently lists 9) so `/hi/about-us/`, `/ko/merge-pdf/`, etc. consolidate cleanly.
   - Clean up unused `MergePdfTool.tsx` / `GenericToolScreen.tsx` promotional alignment (ensure `200 MB` browser RAM safety limit is clearly explained in FAQ/docs).

---

## 7. Search Performance Data Management & Reporting Protocol

All future exported search performance reports from **Google Search Console**, **Bing Webmaster Tools**, and **Yandex Webmaster** must be stored under `marketing-data/` using strict historical isolation:

```text
marketing-data/
├── google-search-console/
│   └── YYYY/
│       ├── YYYY-MM/
│       └── YYYY-Q1/
├── bing-webmaster/
│   └── YYYY/
│       ├── YYYY-MM/
│       └── YYYY-Q1/
├── yandex-webmaster/
│   └── YYYY/
│       ├── YYYY-MM/
│       └── YYYY-Q1/
├── monthly-reports/
│   └── YYYY/
│       └── YYYY-MM/
└── quarterly-reports/
    └── YYYY/
        └── YYYY-Q1/
```

### 7.1 Mandatory Ingestion & Analysis Rules for AI Agents
1. **Verify Property & Reporting Dates First:** Confirm the export is strictly for `mergepdffilesfree.com` and extract exact start and end dates from the file/metadata. **If dates are unclear, ask the user before assigning `YYYY-MM` or `YYYY-Q1`–`Q4`.**
2. **Never Overwrite or Alter Originals:** Store raw CSV/XLSX/PDF files untouched in `YYYY/YYYY-MM/` or `YYYY/YYYY-Q1/` under the matching search engine folder. Check for duplicate filenames, file sizes/hashes, and overlapping date ranges before saving.
3. **Separate Engines & Compare Properly:** Never blend raw Google, Bing, and Yandex files. In `monthly-reports/` and `quarterly-reports/`, compare MoM, QoQ, and Google vs. Bing vs. Yandex only when date ranges and metric definitions match.
4. **Required Analytical Sections in Every Dated Report:**
   - Report header with Source Engine(s), Reporting Start–End Dates, and Generation Timestamp in `Asia/Kolkata` (`IST`)
   - Queries & keywords summary (Clicks, Impressions, CTR, Average Position)
   - Best-performing pages & country/device splits (when exported)
   - High-impression, low-CTR opportunities (for Title/Meta/Snippet optimization)
   - Emerging and declining keywords & pages (MoM / QoQ)
   - Content & social promotion opportunities mapped to **verified live pages**
   - Explicit separation of **Actual Data**, **Calculated Insights**, and **Assumptions**

---

## 8. Social Media Marketing Intelligence (Platform Strategy)

> **Setup Rule:** No monthly social media campaign is generated during initial setup. This section provides the reusable strategic blueprint for future monthly/quarterly campaigns.

### 8.1 Platform Selection & Fit Assessment

| Platform | Profile Status in Repo | Audience & Strategic Fit | Best Content Formats | Priority |
|---|---|---|---|---|
| **Pinterest** | **Verified** (`pinterest.com/mergepdffilesfree/`) | High-intent evergreen search for students, teachers, admins, small business owners, and office productivity workflows. | Vertical step-by-step Pins (`1000×1500` infographics), "How to..." checklists, cheat sheets linking to `/jpg-to-pdf/`, `/split-pdf/`, `/compress-pdf/`, `/education/`. | **High** |
| **LinkedIn** | **Verified** (`linkedin.com/company/mergepdffilesfree/`) | Legal, Finance/Accounting, HR, Compliance, Operations, and IT leaders who care about GDPR/HIPAA and eliminating cloud document leaks & SaaS seat costs. | Carousels (Cloud vs. In-Browser security comparison), B2B use-case posts, founder/architecture insights linking to `/business/`, `/security/`, `/flatten-pdf/`, `/sign-pdf/`. | **High** |
| **YouTube (incl. Shorts)** | *Not yet linked in `site-config.ts`* | Huge evergreen search demand for "how to merge PDF free", "how to compress PDF under 2MB", "how to extract text from scanned PDF". | 30–60s Shorts (screen-recorded tool demos), 2–4 min walkthrough tutorials linking to live tools + `/guides/`. | **High** |
| **Reddit** | **Verified** (`reddit.com/user/mergepdffilesfree/`) | Privacy-conscious users (`r/privacy`, `r/selfhosted` discussions on zero-upload tools), students (`r/college`, `r/GradSchool`), webdev (`r/webdev` for WebAssembly/client-side engineering). *Must follow strict anti-spam / 9:1 value-first subreddit rules.* | Technical explanations of client-side `ArrayBuffer` / WebAssembly PDF processing, helpful non-spammy problem/solution replies when users ask for no-upload PDF tools. | **Medium-High** |
| **Dev.to** | **Verified** (`dev.to/mergepdffilesfree`) | Developers interested in Next.js static export, WebAssembly, `pdf-lib`, `pdf.js`, `Tesseract.js` in-browser OCR, and privacy-by-design architecture. | Deep technical tutorials, architecture breakdowns, benchmarks linking to `/how-it-works/` and `/guides/how-webassembly-is-changing-in-browser-document-management/`. | **Medium** |
| **Medium** | **Verified** (`medium.com/@mergepdffilesfree`) | Professionals and general tech readers searching for digital privacy, metadata scrubbing, and remote-work productivity. | Republished/adapted long-form guides with canonical awareness linking to `/guides/*` and `/security/`. | **Medium** |
| **Quora** | **Verified** (`quora.com/profile/Mergepdffilesfree`) | High-intent Q&A traffic ("Is it safe to upload bank statements to free PDF mergers?", "How to remove metadata from a PDF?", "How to sign a PDF without Adobe?"). | Direct educational answers explaining cloud upload risks + step-by-step browser workflow linking to `/security/`, `/edit-metadata-pdf/`, `/sign-pdf/`. | **Medium** |
| **X (Twitter)** | *Not yet linked in `site-config.ts`* | Indie hackers, privacy advocates, tech founders, journalists (metadata privacy tips), and quick product updates. | Short threads ("Why your PDF leaks your computer username + how to scrub it locally"), quick GIF tool demos, build-in-public architecture notes. | **Medium** |
| **Instagram** | *Not yet linked in `site-config.ts`* | Students, freelancers, creators, small business owners on mobile (Reels + saveable carousels). | 30s Reels ("Upload limit 2MB? Shrink your PDF in browser"), 5-slide educational carousels ("5 PDF mistakes before sending a resume or contract"). | **Medium** |
| **TikTok** | *Not yet linked in `site-config.ts`* | Gen-Z students, job seekers, and mobile-first workers looking for fast free hacks (homework photos to PDF, signing forms on phone). | Short vertical screen-capture hacks ("Don't pay $15/mo just to combine 2 PDFs"), voiceover demos for `/jpg-to-pdf/`, `/sign-pdf/`, `/compress-pdf/`. | **Medium (Region-dependent)** |
| **Facebook** | **Verified** (`facebook.com/mergepdffilesfree/`) | Broad consumer, small-business, educator, and international/multilingual groups (especially India, LatAm, Europe, MENA). | Useful tips, short demo videos, localized tool spotlights linking to `/es/`, `/fr/`, `/it/`, `/pt/`, `/hi/`, `/ar/`. | **Medium-Low** |

### 8.2 Verified Content Ideas Connected to Live Pages

| Content Angle | Format | Target Platforms | Connected Live URL(s) |
|---|---|---|---|
| **"Zero-Upload PDF Privacy: Why 'Deleted After 1 Hour' Isn't Zero-Knowledge"** | Carousel / Infographic / Thread | LinkedIn, Instagram, X, Pinterest | `/security/`, `/how-it-works/`, `/guides/the-security-risks-of-cloud-pdf-editors-vs-local-browser-processing/` |
| **"How to Turn Handwritten Homework or Receipt Photos into One Clean PDF"** | Short Video / Pin / Tutorial | Pinterest, TikTok, YouTube Shorts, Instagram Reels | `/jpg-to-pdf/`, `/education/` |
| **"Government or Job Portal Rejected Your 15MB PDF? Shrink It Locally"** | Problem/Solution Short Video & Post | YouTube Shorts, TikTok, Facebook, Reddit (value replies) | `/compress-pdf/`, `/guides/why-in-browser-pdf-compression-outperforms-server-uploads/` |
| **"Hidden Metadata Inside Your PDFs (Author Name, OS, Local Paths) & How to Scrub It"** | Educational Thread / Article / Q&A | LinkedIn, X, Quora, Medium | `/edit-metadata-pdf/`, `/guides/complete-guide-to-pdf-metadata-and-digital-privacy/` |
| **"Why You Should Flatten Fillable PDF Contracts Before Emailing Them"** | B2B Tip Post / Carousel | LinkedIn, Quora, Medium | `/flatten-pdf/`, `/guides/ultimate-guide-to-securing-sensitive-pdf-documents/` |
| **"Sign PDFs in Your Browser Without Creating an Account or Uploading Your Contract"** | Product Demo Video / Pin | LinkedIn, YouTube, Pinterest, Facebook | `/sign-pdf/`, `/business/` |
| **"Extract Text from Scanned PDFs Using Client-Side OCR (Tesseract.js + PDF.js)"** | Developer Breakdown + Demo | Dev.to, Medium, YouTube, X | `/pdf-to-txt/`, `/how-it-works/` |
| **"Building a 26-Language Zero-Backend PDF Suite with Next.js Static Export & WebAssembly"** | Engineering Case Study | Dev.to, LinkedIn, Medium, Reddit (`r/webdev`) | `/about-us/`, `/guides/how-webassembly-is-changing-in-browser-document-management/` |

---

## 9. Master Ledger: Verified vs. Incomplete / Unverified Items

| Item | Status | Marketing / Agent Action Required |
|---|---|---|
| Brand (`MergePDFFilesFree`), URL (`https://mergepdffilesfree.com/`), Founder (`Rajesh Rajput`), Parent (`GrowAutoAI`), Email (`hello@mergepdffilesfree.com`) | **Verified** | Use consistently across all outputs. |
| `19` fully implemented client-side PDF tools & `5` English `/guides/*` articles | **Verified Live** | Safe to promote actively with exact URLs. |
| `5` incomplete tools (`/protect-pdf/`, `/pdf-to-jpg/`, `/pdf-to-png/`, `/grayscale-pdf/`, `/invert-pdf/`) | **Incomplete Execution Logic** | **Do NOT promote their unimplemented behaviors** (AES encryption, JPG/PNG export, grayscale, color inversion) until fixed in `GenericToolScreen.tsx`. |
| `200 MB` client-side RAM safety threshold | **Verified Limit** | State accurately if discussing large files; avoid claiming unlimited multi-GB processing. |
| `26` languages & `641` sitemap URLs | **Verified** | Leverage international pages (`es`, `fr`, `it`, `de`, `pt`, `ja`, `ar`, `hi`, etc.) for multilingual SEO. |
| `9` verified social/directory URLs (`site-config.ts`) | **Verified** | Link directly; treat X, Instagram, YouTube, TikTok URLs as **uncreated/unverified** until confirmed by user. |
| `StructuredData.tsx` rating (`4.9` / `1450` reviews) | **Unverified Claim** | Do not cite in ads, social copy, or press materials without external verification. |
| Google Ads / AdSense | **Disabled in Code** | Currently `return null` in `AdPlaceholder.tsx`; do not claim ad-supported caveats inconsistently without checking live toggle. |
| Bing Webmaster verification and Bing export | **Missing** | Bing verification and exports are pending. The [Google Search Console workbook](https___mergepdffilesfree.com_-Performance-on-Search-2026-12-03.xlsx) is available in this snapshot. |
