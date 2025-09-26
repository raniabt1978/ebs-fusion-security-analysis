# EBS → Fusion Security Analysis (Role & Responsibility Sprawl)

This repo supports my Oracle migration portfolio by showing how 
E-Business Suite (EBS) responsibility sprawl and Fusion HCM role sprawl 
mirror each other, and why governance must be redesigned during migration.

## 📌 What's included

### EBS (Part 1)
- `EBS_Responsibility_Sprawl.sql` — query for responsibilities per user.
- `EBS_Responsibility_Sprawl_Output.csv` — anonymized sample results.
- `EBS_Responsibility_Sprawl_Chart.png` — chart of top outliers.

### Fusion HCM (Part 2)
- `Fusion_Role_Sprawl_Definition.catalog` — OTBI analysis definition (no data).
- `Fusion_Role_Sprawl_Anonymized.xlsx` — anonymized outputs + KPIs.
- `Fusion_Role_Sprawl_Distribution.png` — role distribution (outlier spikes).
- `Fusion_Role_Sprawl_KeyMetrics.png` — key risk metrics summary.

### Slides
- `EBS_Security_Analysis_Part1.pdf`
- `Fusion_Security_Analysis_Part2.pdf`

## 🚨 Key Findings
- In EBS, some users held 200+ responsibilities → sprawl risk.
- In Fusion HCM, most users have 1–3 roles, but outliers exceed 50+.
- 95th percentile > 10 roles, with 70+ users breaching this threshold.

## 🛠 Migration Guidance
- **Don’t replicate EBS sprawl into Fusion.** Use Role Catalog + Job/Data Roles.
- **Apply thresholds and watchlists.** Use median + P95 to track outliers.
- **Certify at cutover.** Access review + certification before go-live.

## 🔐 Security Note
- All user names anonymized (`USR_###`).
- Only OTBI report definitions are shared, not raw client data.

---
