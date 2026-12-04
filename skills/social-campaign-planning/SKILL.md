---
name: social-campaign-planning
description: Keep dated evidence and monthly social calendars within one brand and platform.
---

# social campaign planning

Pick the website and platform from the task. Keep exports under their source date and record the snapshot date and filename in the plan. Record missing evidence as unavailable. Start each campaign in marketing-data/YYYY-MM-DD/<platform>/ using its start date and record the full campaign period. Use actual posting dates and times. Default to Asia/Kolkata unless the brief or account specifies another timezone.

For each post capture objective, locale, account or board, copy, asset, destination, publish date and time with timezone, status and published URL when available. Track draft, approved, scheduled and published status. Confirm the brand, destination and account before separately authorized scheduling. Add more platforms using the same dated layout.

## Portable post record

Use one row per post in CALENDAR.csv, or equivalent fields in a dated plan.

```csv
post_id,publish_at,timezone,platform,account,format,objective,locale,copy_path,creative_brief_path,asset_path,alt_text_or_captions_path,destination_url,source_snapshot,review_status,publish_status,published_url
```

Assign a stable post ID. Use ISO 8601 publishing times with an offset and record the timezone name. Keep paths relative to the campaign folder. Batch-approved drafts remain in the same post records through scheduling and publishing. Check an existing post ID and schedule or publication record before retrying. Record the confirmed platform ID or URL when available. Keep credentials in the authorized account integration.
