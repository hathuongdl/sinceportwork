---
title: "Sales Performance Dashboard"
description: "Tableau dashboard tracking real-time sales KPIs, regional breakdowns, and rep performance for the commercial team."
date: 2024-12-01
tools: [Tableau, SQL, PostgreSQL]
live_url: "https://public.tableau.com/views/yourview"
tags: [Tableau, Dashboard, Sales, KPI]
---

## Dashboard Overview

This Tableau dashboard is used daily by the commercial team and reviewed weekly in sales stand-ups.
It consolidates data from the CRM and order management system via a PostgreSQL warehouse.

## Pages & Views

| Page | Purpose |
|------|---------|
| **Executive Summary** | High-level KPIs: total revenue, quota attainment %, deals closed |
| **Regional Breakdown** | Map view with revenue by territory and YoY change |
| **Rep Performance** | Ranked table of sales reps vs. quota with sparklines |
| **Pipeline Trend** | Weekly pipeline value by stage over rolling 12 weeks |
| **Product Mix** | Stacked bar of revenue by product line per region |

## Key Metrics Tracked

- **Total Revenue** vs. Target (gauge chart)
- **Month-over-Month Growth** (line + bar combo)
- **Win Rate** by stage and rep
- **Average Deal Size** trend
- **Days to Close** distribution

## Design Decisions

- Color scheme follows brand guidelines: ocean blue primary, teal accents for positive trends.
- Red is reserved exclusively for missed targets — avoids false alarms.
- All filters are top-of-page and cross-filter all views simultaneously.
- Mobile layout optimized for tablet (used by field reps on iPads).

## Data Refresh

The underlying extract refreshes every 4 hours via Tableau Server scheduled extract.
Source SQL runs in under 8 seconds against the warehouse.
