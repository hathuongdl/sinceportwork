---
layout: default
title: SQL Scripts
description: SQL queries for data extraction, transformation, and reporting
---

<div class="page-header">
  <h1>SQL Scripts</h1>
  <p>Queries for extraction, transformation, aggregation, and reporting</p>
</div>

<section class="section">
  <div class="container">

    {% if site.sql.size > 0 %}
    <div class="grid grid--3">
      {% assign scripts = site.sql | sort: 'date' | reverse %}
      {% for script in scripts %}
      <a href="{{ script.url | relative_url }}" class="card" style="text-decoration:none;">
        <div class="card-thumbnail-placeholder">🗄️</div>
        <div class="card-body">
          <div class="card-title">{{ script.title }}</div>
          <div class="card-description">{{ script.description }}</div>
          <div class="tags">
            <span class="badge badge--sql">{{ script.dialect | default: "SQL" }}</span>
            {% for tag in script.tags limit: 3 %}
              <span class="tag">{{ tag }}</span>
            {% endfor %}
          </div>
          <div class="card-footer">
            <span class="card-date">{{ script.date | date: "%b %Y" }}</span>
            <span class="card-link">View →</span>
          </div>
        </div>
      </a>
      {% endfor %}
    </div>

    {% else %}
    <div class="empty-state">
      <div class="empty-icon">🗄️</div>
      <p>SQL scripts coming soon. Check back shortly.</p>
    </div>
    {% endif %}

  </div>
</section>
