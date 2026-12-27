# Verified dataset results
240 unique claims; no missing fields. Requested 1253160; paid 799584; approved 192 (80%), rejected 48 (20%). Requested by policy: Auto 309960, Property 318180, Liability 308400, Other 316620. Claim counts are not exposure-adjusted risk rates.

## Independent validation
All 240 records have unique IDs, no empty fields, valid dates and non-negative monetary amounts. All payments are at most the requested amount and all statuses are Approved or Rejected. Average settlement time for approved claims: 2087 / 192 = 10.87 days.
Results independently recalculated from the repository CSV. Native Python, MySQL and Power BI execution not verified.
