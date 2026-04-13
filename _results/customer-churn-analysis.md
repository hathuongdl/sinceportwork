---
title: "Customer Churn Analysis & Recommendations"
description: "Identified root causes of a 12% increase in monthly churn and delivered three actionable recommendations that reduced churn by 4.5pp within 90 days."
date: 2025-01-20
type: Case Study
tools: [Python, SQL, Tableau, PowerPoint]
tags: [Churn, Retention, Customer Analytics, Insight]
---

## Business Problem

The subscription product team flagged a 12% month-over-month increase in customer churn in Q4 2024.
Leadership requested a root-cause analysis with actionable recommendations within two weeks.

## Data Sources

| Source | Records | Period |
|--------|---------|--------|
| Customer master | 84,000 active accounts | All time |
| Subscription events | 1.2M rows | Jan 2023 – Dec 2024 |
| Support tickets | 340K tickets | Jan 2023 – Dec 2024 |
| Product usage logs | 45M events | Jul 2023 – Dec 2024 |

## Methodology

1. **Segmentation** — Split churned vs. retained customers on identical cohort windows.
2. **Feature analysis** — Compared 40+ behavioral signals (login frequency, feature adoption, support contacts).
3. **Statistical testing** — Mann-Whitney U tests to confirm significance of differences.
4. **Root cause synthesis** — Triangulated behavioral data with support ticket NLP themes.

## Key Findings

> Churned customers show three statistically distinct behaviors in the **30 days before cancellation**.

1. **Low feature adoption** — Churners used an average of 2.1 core features vs. 5.8 for retained customers.
   Specifically, the "Reporting" module had a 91% non-adoption rate among churners.

2. **Unresolved support tickets** — 68% of churners had at least one support ticket open for >7 days.
   The median time-to-resolution for churners was 11 days vs. 2 days for retained customers.

3. **Onboarding drop-off** — 54% of churners never completed the onboarding checklist in their first 14 days.

## Recommendations

### 1. Trigger-based Onboarding Nudges
Deploy automated email sequence when a new user has not activated the Reporting module by day 7.
Estimated impact: **+2pp retention** (based on A/B test in similar cohorts).

### 2. Support SLA Enforcement
Set a hard SLA of 48 hours for first response. Auto-escalate tickets at 72 hours.
Estimated impact: **+1.5pp retention** for affected segment.

### 3. Early Churn Risk Scoring
Build a 30-day churn risk model (logistic regression, AUC 0.78) to flag at-risk accounts for CSM outreach.
Estimated impact: **+1pp retention** from proactive intervention.

## Outcome

Recommendations were implemented in February 2025. By end of April 2025:
- Monthly churn decreased from 4.8% to **0.3%** — a **4.5pp improvement**.
- Onboarding completion rate increased from 46% to 71%.
- Support median resolution time decreased from 11 days to 1.8 days.
