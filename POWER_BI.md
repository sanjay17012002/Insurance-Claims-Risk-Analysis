# Dashboard build
Import data.csv in Power BI Desktop; rename table claims; set date type Date and monetary fields Whole Number.

DAX measures (create separately):
```dax
Records = COUNTROWS(claims)
Requested = SUM(claims[claim_amount])
Paid = SUM(claims[paid_amount])
Approval Rate = DIVIDE(CALCULATE(COUNTROWS(claims),claims[status]="Approved"),[Records])
Avg Settlement Days = CALCULATE(AVERAGE(claims[settlement_days]),claims[status]="Approved")
```
Add KPI cards, category bar chart, monthly trend line and category slicer. Compare totals to RESULTS.md.  Save PBIX locally. Native dashboard not yet built.