# GrowAutoAI Search & Brand Data Analysis (`2026-12-03` Snapshot)

**Analysis Date:** `2026-12-11` (`Asia/Kolkata`)  
**Primary Sources:**
1. [Google Search Console Performance Export](../2026-12-03/https___growautoai.com_-Performance-on-Search-2026-12-03.xlsx) (`Web` search, `2026-09-02` to `2026-12-01`, 91 days)
2. [MARKETING_MASTER_CONTEXT.md](../2026-12-03/MARKETING_MASTER_CONTEXT.md) (code-verified site audit updated `2026-12-03`)
3. [LinkedIn Campaign Plan](../2026-12-06/linkedin/CAMPAIGN_PLAN.md) (`2026-12-06` audit & first post)
4. Bing Webmaster Tools / Yandex Webmaster / GA4 exports: **Unavailable** in current workspace snapshot.

---

## 1. Google Search Console — Actual Numbers (`2026-09-02` to `2026-12-01`)

### 1.1 Overall & Monthly Trend (`Chart` sheet, 91 daily rows)
- **91-Day Total:** **39 clicks**, **398 impressions**, **9.80% weighted CTR** (`39 / 398`).
- **Monthly Breakdown (calculated directly from daily `Chart` rows):**
  - **September 2026** (`2026-09-02`–`2026-09-30`, 29 days): **23 clicks**, **142 impressions**, **16.20% CTR**
  - **October 2026** (`2026-10-01`–`2026-10-31`, 31 days): **13 clicks**, **116 impressions**, **11.21% CTR**
  - **November 2026** (`2026-11-01`–`2026-11-30`, 30 days): **3 clicks**, **139 impressions**, **2.16% CTR**
  - **December 1, 2026** (1 day): **0 clicks**, **1 impression**, **0.00% CTR**
- **Key Observation:** Monthly impressions stayed steady (`116–142/month`), but clicks fell sharply from 23 in September to 3 in November as non-branded/service queries surfaced at lower positions (`30–90+`).

### 1.2 Device Breakdown (`Devices` sheet — reconciles to 39 clicks / 398 impressions)
| Device | Clicks | Impressions | Weighted CTR | Avg. Position |
| :--- | ---: | ---: | ---: | ---: |
| **Mobile** | 24 | 138 | 17.39% | 6.19 |
| **Desktop** | 15 | 259 | 5.79% | 31.97 |
| **Tablet** | 0 | 1 | 0.00% | 3.00 |

- **Implication:** Desktop captures 65.1% of impressions (`259/398`) at deep average position (`31.97`), while Mobile drives 61.5% of clicks (`24/39`) at position `6.19`. Social and Pinterest creatives must be mobile-first and visually legible at thumbnail scale (`300 × 450` preview).

### 1.3 Country Breakdown (`Countries` sheet — reconciles to 39 clicks / 398 impressions)
| Country | Clicks | Impressions | Weighted CTR | Avg. Position |
| :--- | ---: | ---: | ---: | ---: |
| **India** | 36 | 261 | 13.79% | 16.43 |
| **United States** | 0 | 57 | 0.00% | 25.88 |
| **United Kingdom** | 0 | 30 | 0.00% | 53.20 |
| **Nigeria** | 2 | 3 | 66.67% | 45.00 |
| **Lebanon** | 1 | 2 | 50.00% | 14.00 |
| **Other 21 Countries** | 0 | 45 | 0.00% | — |

- **Implication:** India accounts for **92.3% of all clicks** (`36/39`) and **65.6% of impressions** (`261/398`). US (`57` impr) and UK (`30` impr) show international discovery with zero clicks yet. English-language Pinterest Pins targeting SMBs, local service businesses, and B2B founders fit both India and global English markets (`US`, `UK`, `UAE`, `CA`, `AU`).

### 1.4 Top Pages (`Pages` sheet — 20 URLs, 40 page-row clicks / 850 page-row impressions)
*(Note: GSC `Pages` and `Queries` are separate aggregation views and do not sum to the site-level `Chart` total of 39/398; also note GSC recorded `https://growautoai.com/` non-www URLs while canonical `<link>` and `sitemap.xml` use `https://www.growautoai.com/`.)*

| Page Path | Clicks | Impressions | Avg. Position | Status / Gap |
| :--- | ---: | ---: | ---: | :--- |
| `/` (Home) | 30 | 254 | 18.50 | Primary click driver; fix duplicate `<h1>` |
| `/careers` | 8 | 113 | 13.18 | Recruitment search demand |
| `/about` | 1 | 94 | 3.65 | Brand/leadership trust page |
| `/blog` | 1 | 36 | 9.25 | Blog hub |
| `/services` | 0 | 87 | 5.45 | High visibility, 0 clicks (opportunity) |
| `/services/web-mobile-app-development` | 0 | 50 | 35.02 | Only service subpage with impressions |
| `/industry` | 0 | 48 | 7.77 | 20 verticals listed, no click yet |
| `/contact` | 0 | 47 | 4.70 | High-intent consultation page |
| `/blog/mobile-app-development-trends-2026` | 0 | 24 | 10.50 | Close to page-1 threshold |
| `/blog/saas-mvp-custom-api-integration` | 0 | 22 | 74.50 | Needs authority & internal links |
| `/blog/advanced-local-seo-strategies` | 0 | 13 | 9.54 | **Top local SEO / GMB entry point** |
| `/blog/performance-marketing-vs-traditional-ads` | 0 | 4 | 20.50 | Paid vs organic B2B education |
| `/blog/whatsapp-ai-chatbots-automation` | 0 | 3 | 6.00 | Strong position, very low impressions |
| `/blog/corporate-identity-premium-branding` | 0 | 3 | 11.67 | Branding authority topic |
| `/blog/custom-web-development-vs-wordpress` | 0 | 3 | 18.67 | Covered in LinkedIn Day 1 |
| `/blog/workflow-crm-automation-integration` | 0 | 3 | 21.00 | CRM/Zapier/Tally workflow topic |
| `/free-tools` | 0 | 1 | 6.00 | Incomplete meta description |
| `/blog/conversion-rate-optimization-cro` | 0 | 1 | 30.00 | CRO topic |

**Zero-Impression Core Pages in GSC (`2026-09-02` to `2026-12-01`):**
- `https://www.growautoai.com/services/seo-services` (**0 impressions**)
- `https://www.growautoai.com/services/digital-marketing` (**0 impressions**)
- `https://www.growautoai.com/services/ai-automation` (**0 impressions**)
- `https://www.growautoai.com/services/ui-ux-branding` (**0 impressions**)
- `https://www.growautoai.com/blog/ecommerce-website-development-ui-ux-secrets` (**0 impressions**)

### 1.5 Top Visible Queries (`Queries` sheet — 26 rows, 0 clicks / 117 impressions)
- **Service & Commercial Queries:**
  - `custom software development, web development, mobile app development, seo & local seo, ai development` — **27 impressions**, pos `52.15` (matches site meta/title keywords)
  - `custom saas mvp` (`14` impr, pos `86.0`) + `custom saas mvp development` (`4` impr, pos `85.5`) = **18 impressions**
  - `mongodb limited mobile apps` (`1` impr, pos `21.0`)
- **Brand / Near-Brand Discovery Confusion:**
  - `grow ai` (`22` impr, pos `83.5`), `grow` (`15` impr, pos `5.07`), `growai` (`5` impr), `grow ia` (`4` impr), `itgrow` (`2` impr), `आईटी ग्रो` (`2` impr), `getgrowai` (`2` impr), `groauto` (`1` impr), `growauto` (`1` impr), `grow ai company` (`1` impr).
  - **Insight:** Searchers often type fragmented brand variations (`grow ai`, `growauto`, `growth ai`) and are NOT yet discovering **GrowAutoAI** for **Google Business Profile (GMB) / Local SEO**, **WhatsApp AI Automation**, **Performance Marketing**, or **UI/UX Branding** because 4 of the 5 service pages had zero GSC impressions.

---

## 2. Strategic Implications for the 30-Day Pinterest Campaign

1. **Clarify Brand Identity Immediately ("What We Do vs. What We Don't Do"):**
   - Because queries like `grow ai`, `grow`, and `आईटी ग्रो` show brand ambiguity, Day 1 and recurring positioning Pins must establish **GrowAutoAI** clearly as a **B2B & SMB IT, AI Automation, Local SEO (GBP/GMB), Web/SaaS Engineering & Performance Growth Agency**—and explicitly state what we do *not* do (no fake ranking guarantees, no spammy shortcuts, no cookie-cutter pricing without scope).
2. **Drive Discovery to Zero-Impression Service Pages & High-Potential Blogs:**
   - Every Pinterest Pin pairs a standalone, saveable educational framework (checklist, before/after, decision matrix, or step-by-step workflow) with the exact canonical `https://www.growautoai.com/...` page—boosting discovery for `/services/seo-services`, `/services/ai-automation`, `/services/digital-marketing`, `/services/ui-ux-branding`, `/services/web-mobile-app-development`, `/free-tools`, and `/blog/*`.
3. **Spotlight GMB / Google Business Profile & Local Business Growth:**
   - Code-verified site capabilities explicitly include **GBP optimization, Google Maps Top 3 (`Local Dominance`), local citations, and `5-Star Reputation` review workflows**, backed by `/blog/advanced-local-seo-strategies` (`13` GSC impressions, pos `9.54`). Dedicating a core series of Pins to practical GBP/Local SEO + WhatsApp Speed-to-Lead workflows directly serves Indian & global SMBs.
4. **Canonical URL Consistency:**
   - Always link to **`https://www.growautoai.com/...`** (with `www`), matching `<link rel="canonical">` and `sitemap.xml`, and never link to `/allinquiry`, `/thanks`, `/404`, or unverified claims.
5. **Parallel Website SEO Fixes (Tracked Separately from Pinterest):**
   - Separate from Pinterest, the codebase audit in `MARKETING_MASTER_CONTEXT.md` flags fixing duplicate `<h1>` on `index.php`, inverted `<h1>`/`<h2>` on inner pages, `.2M` typo on `services/seo-services.php`, `free-tools.php` meta tags, partner logo `alt` mismatches, `allinquiry.php` `noindex`, and adding internal links from the 10 blog posts to `/services/*`.
