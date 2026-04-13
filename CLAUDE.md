# CLAUDE.md — BI Portfolio (Jekyll + GitHub Pages)

## Project Overview

This is a personal **Business Intelligence Analyst** portfolio website built with **Jekyll** and hosted on **GitHub Pages**.

- **Purpose:** Showcase BI work including EDA notebooks, SQL scripts, data visualizations, and analysis results/insights.
- **Stack:** Jekyll (static site generator), GitHub Pages (hosting), SCSS (styling), Markdown (content).
- **Theme:** White and blue ocean — professional, clean, data-focused.

---

## Directory Structure

```
sinceportwork/
├── _config.yml          # Jekyll site configuration
├── Gemfile              # Ruby gem dependencies
├── index.md             # Home / landing page
├── about.md             # About page
├── _layouts/            # HTML layout templates
│   ├── default.html     # Base layout (header, nav, footer)
│   ├── home.html        # Landing page layout
│   └── project.html     # Individual project/item layout
├── _includes/           # Reusable HTML partials
│   ├── header.html
│   ├── footer.html
│   └── nav.html
├── _sass/               # SCSS partials
│   ├── _variables.scss  # Color palette, fonts, spacing
│   ├── _base.scss       # Global resets and typography
│   ├── _layout.scss     # Page structure and grid
│   ├── _components.scss # Cards, badges, buttons
│   └── _syntax.scss     # Code block highlighting
├── assets/
│   ├── css/
│   │   └── main.scss    # Entry point — imports all _sass partials
│   ├── images/          # Project screenshots, charts, logos
│   └── files/           # Downloadable SQL scripts, PDFs, etc.
├── _notebooks/          # EDA and analysis Jupyter notebook projects
├── _sql/                # SQL script projects
├── _visuals/            # Dashboard and chart showcase projects
└── _results/            # Insights, reports, and findings
```

---

## Content Collections

Each collection lives in its own folder and uses Markdown front matter.

### `_notebooks/` — EDA & Analysis Notebooks
```yaml
---
title: "Project Title"
description: "Brief description"
date: YYYY-MM-DD
tools: [Python, Pandas, Seaborn]
notebook_url: "https://nbviewer.org/..."   # or GitHub link
thumbnail: /assets/images/notebook-thumb.png
tags: [EDA, Python, Retail]
---
```

### `_sql/` — SQL Scripts
```yaml
---
title: "Script Title"
description: "What the query does"
date: YYYY-MM-DD
dialect: PostgreSQL                         # MySQL, BigQuery, etc.
github_url: "https://github.com/..."
tags: [SQL, PostgreSQL, Sales]
---
```

### `_visuals/` — Dashboards & Charts
```yaml
---
title: "Dashboard Title"
description: "What it shows"
date: YYYY-MM-DD
tools: [Tableau, Power BI, Matplotlib]
live_url: "https://public.tableau.com/..."
thumbnail: /assets/images/visual-thumb.png
tags: [Tableau, Dashboard, Finance]
---
```

### `_results/` — Insights & Reports
```yaml
---
title: "Analysis Title"
description: "Key finding summary"
date: YYYY-MM-DD
type: Report                                # Report | Insight | Case Study
tools: [Excel, SQL, Python]
pdf_url: /assets/files/report.pdf
tags: [Insight, Churn, Marketing]
---
```

---

## Design System

### Color Palette (defined in `_sass/_variables.scss`)

| Variable              | Hex       | Usage                        |
|-----------------------|-----------|------------------------------|
| `$color-primary`      | `#0A4B7C` | Nav bar, headings, CTAs      |
| `$color-secondary`    | `#1A7BC4` | Links, hover states          |
| `$color-accent`       | `#00B4CC` | Badges, highlights, accents  |
| `$color-light-bg`     | `#EBF5FB` | Section alternating bg       |
| `$color-white`        | `#FFFFFF` | Cards, main background       |
| `$color-text`         | `#2C3E50` | Body text                    |
| `$color-text-muted`   | `#6B7E8F` | Subtitles, meta info         |

### Typography
- **Headings:** `Montserrat` (Google Fonts)
- **Body:** `Inter` (Google Fonts)
- **Code:** `Fira Code` (Google Fonts)

---

## Development Rules

- **Never edit `_config.yml`** to change `baseurl` or `url` without confirming the GitHub Pages repo name first.
- **All new content goes into the appropriate collection folder** (`_notebooks/`, `_sql/`, `_visuals/`, `_results/`) — not loose in the root.
- **Images** go into `assets/images/`, named with project slug (e.g., `retail-eda-thumb.png`).
- **Downloadable files** (SQL scripts, PDFs) go into `assets/files/`.
- **Do not modify the color palette** without updating all four variables together to maintain the blue-ocean consistency.
- **Front matter is required** on every collection item — do not create items without all required fields filled.
- **Do not add JavaScript frameworks** — keep the site lean and fast; vanilla JS only if needed.

---

## GitHub Pages Deployment

1. Push to the `main` branch — GitHub Pages auto-builds.
2. Ensure `Gemfile` lists `github-pages` gem for compatibility.
3. Repository must be public, or GitHub Pro/Team for private Pages.
4. Custom domain: add a `CNAME` file in the repo root with the domain name.

## Local Development (Docker)

The site runs inside Docker to avoid Ruby version conflicts on the host machine.

```bash
# First time — build the image
docker compose up --build

# Subsequent runs
docker compose up

# Visit http://localhost:4000
# Livereload is active on port 35729
```

To stop:
```bash
docker compose down
```

> Do NOT use `bundle exec jekyll serve` directly on the host — the system Ruby 2.7
> conflicts with the gems required by Jekyll 4. Always use Docker.
