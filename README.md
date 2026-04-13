# BI Portfolio — Jekyll + GitHub Pages

Personal portfolio website for a Business Intelligence Analyst.
Built with Jekyll 4, styled with a white & blue ocean theme, hosted on GitHub Pages.

---

## Prerequisites

Install these once on your Windows machine before anything else.

### 1. Docker Desktop
1. Download from [https://www.docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop)
2. Run the installer and follow the prompts
3. Restart your computer when asked
4. Open **Docker Desktop** — wait until the whale icon in the taskbar shows **"Engine running"**

### 2. Git
1. Download from [https://git-scm.com/download/win](https://git-scm.com/download/win)
2. Run the installer with all default options
3. Open **Git Bash** (installed with Git) to verify:
   ```bash
   git --version
   ```

---

## Setup

### Step 1 — Clone the repository
Open **Git Bash** or **PowerShell** and run:
```bash
git clone https://github.com/hathuongdl/sinceportwork.git
cd sinceportwork
```

### Step 2 — Build the Docker image
```bash
docker compose up --build
```
This will:
- Pull the Ruby 3.3 image
- Install all gem dependencies inside the container
- Start the Jekyll development server

> First build takes 2–5 minutes. Subsequent starts are much faster.

### Step 3 — Open the website
Once you see this line in the terminal:
```
Server address: http://0.0.0.0:4000/
```
Open your browser and go to:
```
http://localhost:4000
```

---

## Daily Usage

### Start the server
```bash
docker compose up
```

### Stop the server
Press `Ctrl + C` in the terminal, then:
```bash
docker compose down
```

### Livereload
Any change you save to a page, post, or SCSS file is automatically reflected in the browser.
No restart needed — **except** when you edit `_config.yml` (see below).

---

## Editing Content

### Update personal info
Open `_config.yml` and edit the `author` block:
```yaml
author:
  name: "Your Name"
  title: "Your Job Title"
  email: "your@email.com"
  linkedin: "https://linkedin.com/in/yourprofile"
  github: "https://github.com/yourusername"
  avatar: "/assets/images/avatar.png"
```

### Update work experience
Edit the `experience` list in `_config.yml`:
```yaml
experience:
  - period: "2023 — Present"
    role: "Senior BI Analyst"
    company: "Company Name"
    type: "Full-time"
    description: >
      Your description here.
    tags: [Tableau, SQL, Python]
```

> After any change to `_config.yml`, restart the server:
> ```bash
> docker compose down && docker compose up
> ```

### Add your avatar
Copy your photo to:
```
assets/images/avatar.png
```
Supported formats: `.jpg`, `.jpeg`, `.png`, `.webp`
If no file is found, the initials placeholder is shown automatically.

---

## Adding Projects

Each section has its own folder. Create a `.md` file inside the matching folder.

| Section | Folder |
|---|---|
| EDA Notebooks | `_notebooks/` |
| SQL Scripts | `_sql/` |
| Dashboards & Visuals | `_visuals/` |
| Insights & Reports | `_results/` |

### Example — add a notebook

Create `_notebooks/my-project.md`:
```markdown
---
title: "Sales EDA"
description: "Exploratory analysis of 2024 sales data."
date: 2024-12-01
tools: [Python, Pandas, Seaborn]
notebook_url: "https://github.com/..."
tags: [EDA, Sales, Python]
---

## Overview
Write your project content here in Markdown.
```

---

## Publishing to GitHub Pages

### First time
1. Create a repository on GitHub named `yourusername.github.io`
   (or any name for a project site)
2. Update `_config.yml`:
   ```yaml
   url: "https://yourusername.github.io"
   baseurl: ""          # leave empty for user site, or "/repo-name" for project site
   ```
3. Push your code:
   ```bash
   git remote add origin https://github.com/yourusername/yourusername.github.io.git
   git push -u origin main
   ```
4. Go to your repository on GitHub → **Settings** → **Pages**
5. Under **Source**, select **Deploy from a branch** → `main` → `/ (root)`
6. Click **Save** — your site will be live in 1–2 minutes

### Deploy updates
```bash
git add .
git commit -m "your message"
git push
```
GitHub Pages rebuilds automatically on every push to `main`.

---

## Project Structure

```
sinceportwork/
├── _config.yml          ← site settings, author info, work experience
├── Dockerfile           ← Docker build definition
├── docker-compose.yml   ← local dev server config
├── index.md             ← home page
├── about.md             ← about / profile / timeline page
├── notebooks.md         ← notebooks index page
├── sql.md               ← SQL index page
├── visuals.md           ← visuals index page
├── results.md           ← results index page
├── _notebooks/          ← notebook project files
├── _sql/                ← SQL project files
├── _visuals/            ← visual project files
├── _results/            ← result / report files
├── _layouts/            ← HTML page templates
├── _includes/           ← reusable HTML partials (nav, footer)
├── _sass/               ← SCSS stylesheets
└── assets/
    ├── css/             ← compiled CSS entry point
    ├── images/          ← avatar, project thumbnails
    └── files/           ← downloadable PDFs, SQL files
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `docker compose` not found | Make sure Docker Desktop is running |
| Port 4000 already in use | Stop other apps on port 4000, or change `"4000:4000"` to `"4001:4000"` in `docker-compose.yml` |
| Changes not showing | Save the file again; if editing `_config.yml`, restart with `docker compose down && docker compose up` |
| Page shows old content | Hard refresh in browser: `Ctrl + Shift + R` |
| Image not showing | Check the file is in `assets/images/` and the filename matches exactly (case-sensitive) |
