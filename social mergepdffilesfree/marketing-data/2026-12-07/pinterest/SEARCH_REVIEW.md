# Google Search review and SEO priorities

Source is the 3 December 2026 [Search Console workbook](../../2026-12-03/https___mergepdffilesfree.com_-Performance-on-Search-2026-12-03.xlsx) for mergepdffilesfree.com and its [marketing context](../../2026-12-03/MARKETING_MASTER_CONTEXT.md). The report uses Web search and the chart spans 22 September to 1 December 2026. The export filter says Last 3 months. The dated October history inside the context is reference material.

## Search baseline

| Observed chart dates | Clicks | Impressions | Calculated CTR | Approx. weighted position |
|---|---:|---:|---:|---:|
| 22 Sep–1 Dec | 23 | 8,759 | 0.26% | 55.05 |
| 4 Nov–1 Dec | 11 | 6,536 | 0.17% | 53.45 |
| 7 Oct–3 Nov | 10 | 1,790 | 0.56% | 57.36 |

CTR is clicks divided by impressions. Position is calculated using impression-weighted daily positions from the workbook. The latest 28 days brought 3.65× the impressions and one additional click. The Queries view contains 1,000 rows and the Pages view 238. Separate export tabs aggregate differently. The workbook has daily totals but no dated query/page breakdown or query-to-page cross-tab. Page-level MoM movement, actual query landing page and search result appearances require additional Search Console evidence. The Search appearance tab has no data rows.

Desktop recorded 18 clicks from 6,368 impressions (0.28%). Mobile recorded 5 from 2,369 (0.21%). India led clicks with 5 from 878 impressions, while France recorded 2 from 1,348. Brazil recorded 4 from 763. These are Google data. English Pin copy and exact English tool destinations are campaign choices pending Pinterest audience data.

## Page-by-page actions

| Priority | Search Console evidence | Action | Campaign connection |
|---|---|---|---|
| 1. Homepage snippet | 4 clicks / 272 impressions / 1.47% CTR / position 5.27. Separately, “most secure pdf merger with no file retention” had 0 / 193 / position 2.94. | Inspect the query-to-page mapping and rendered Search snippet. Lead with the merge task and explain local file processing in plain language. Replace absolute or unsupported popularity, speed or security claims with specific workflow details. | MPF-01 and seven distinct merge use cases. |
| 2. Organize PDF relevance | 0 / 1,081 / position 52.79. “organize pdf online” yielded 0 / 148 / 63.32, and “rearrange pdf pages online free” 0 / 88 / 44.10. | Treat visibility as the first concern. Explain how to change page order with an original 1–3–2 example, an actual control capture and a check of the downloaded PDF. Add contextual links from the homepage and guides to this exact tool, with descriptive anchor text. | MPF-02 and MPF-25 send readers directly to Organize PDF. |
| 3. JPG to PDF intent | English page 1 / 220 / 0.45% / 76.15. Query “jpg to pdf” 1 / 53 / 19.55, “jpg to pdf converter free” 0 / 21 / 6.67. Spanish page 0 / 77 / 16.91. | Add an example showing several photos becoming one PDF, page order and an output legibility check. Validate the locale-specific query/URL pairs before refreshing Spanish snippets. | MPF-03, 08, 16 and 23 use different source material. |
| 4. Split PDF locale | English 0 / 8 / 17.62, French 1 / 242 / 65.43, German 0 / 208 / 64.87. | Show a concrete difference between saving pages 1–3 and 4–6 as separate files and extracting one selected page. Test translations and connect relevant locale guides to matching tool URLs. | MPF-04 and MPF-21 teach different splitting tasks. |

### Draft snippet copy

- Homepage title — **Merge PDF Files Free Online | MergePDFFilesFree**. Description — **Combine PDF files in your browser. Arrange documents in the right order and download one merged PDF without sending your files to a server.**
- Organize title — **Rearrange PDF Pages Online | MergePDFFilesFree**. Description — **Move PDF pages into the order you need. Preview your document, fix misplaced pages and download the reordered PDF.**
- JPG title — **Convert Multiple JPGs to One PDF | MergePDFFilesFree**. Description — **Turn homework photos, receipts or scanned JPGs into a single PDF. Arrange the images in reading order and download your document.**

## Duplicate-content and rollout checks

- Keep the homepage as the merge tool’s primary English destination. Inspect the reported /merge-pdf/ redirect and homepage canonical in live Search Console URL Inspection before changing anything. Use clean URLs for internal links and keep UTMs for Pinterest attribution.
- Improve existing tool pages. Add firsthand examples that are specific to each operation. Organize PDF explains reordering, Split PDF explains ranges and outputs, and Extract PDF explains one selected subset. Use actual file tests and screenshots with fictional documents.
- Check sitemap access in Search Console. Public web fetch did not retrieve sitemap.xml during this review. Validate self-canonicals and reciprocal hreflang across representative localized tool pages against the deployed HTML. The context documents the intended setup.
- Prioritize live feature QA and copy alignment for the five incomplete tools from the source snapshot. Audit the unverified default aggregate rating before retaining it in deployed markup.
- Review Google search results after deployment using equal periods and the same query, country and device filters where possible. Google may rewrite displayed titles and snippets. Campaign referral traffic and search rankings have their own measurements. [Google people-first content guidance](https://developers.google.com/search/docs/fundamentals/creating-helpful-content) and [canonical guidance](https://developers.google.com/search/docs/crawling-indexing/consolidate-duplicate-urls).
