---
layout: home
title: Home
---

<section class="hero">
  <div class="hero-content">
    <p class="hero-subtitle">Business Intelligence Analyst</p>
    <h1 class="hero-title">Turning Data into<br>Actionable Insights</h1>
    <p class="hero-description">
      I explore, analyze, and visualize data to help organizations make smarter decisions.
      Browse my notebooks, SQL scripts, dashboards, and analysis reports below.
    </p>
    <div class="hero-actions">
      <a href="{{ '/results' | relative_url }}" class="btn btn--primary">View Results</a>
      <a href="{{ '/about' | relative_url }}" class="btn btn--outline">About Me</a>
    </div>
  </div>
</section>

<section class="section">
  <div class="container">
    <div class="section-header">
      <span class="section-label">Latest Work</span>
      <h2>Recent Projects</h2>
    </div>

    <div class="grid grid--3">
      {% assign all_projects = site.notebooks | concat: site.sql | concat: site.visuals | concat: site.results | sort: 'date' | reverse %}
      {% for project in all_projects limit: 6 %}
      <a href="{{ project.url | relative_url }}" class="card" style="text-decoration:none;">
        {% if project.thumbnail %}
          <img class="card-thumbnail" src="{{ project.thumbnail | relative_url }}" alt="{{ project.title }}">
        {% else %}
          <div class="card-thumbnail-placeholder">
            {% if project.category == "notebook" %}📓
            {% elsif project.category == "sql" %}🗄️
            {% elsif project.category == "visual" %}📊
            {% else %}💡{% endif %}
          </div>
        {% endif %}
        <div class="card-body">
          <div class="card-category">{{ project.category | capitalize }}</div>
          <div class="card-title">{{ project.title }}</div>
          <div class="card-description">{{ project.description }}</div>
          <div class="card-footer">
            <span class="card-date">{{ project.date | date: "%b %Y" }}</span>
            <span class="card-link">Read more →</span>
          </div>
        </div>
      </a>
      {% endfor %}
    </div>
  </div>
</section>
