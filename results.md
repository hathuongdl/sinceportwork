---
layout: default
title: Results
description: Insights, reports, and business findings
---

<div class="page-header">
  <h1>Results</h1>
  <p>Insights, reports, and business recommendations from completed analyses</p>
</div>

<section class="section">
  <div class="container">

    {% if site.results.size > 0 %}
    <div class="grid grid--3">
      {% assign results = site.results | sort: 'date' | reverse %}
      {% for result in results %}
      <a href="{{ result.url | relative_url }}" class="card" style="text-decoration:none;">
        <div class="card-thumbnail-placeholder">💡</div>
        <div class="card-body">
          <div class="card-title">{{ result.title }}</div>
          <div class="card-description">{{ result.description }}</div>
          <div class="tags">
            <span class="badge badge--result">{{ result.type | default: "Insight" }}</span>
            {% for tag in result.tags limit: 3 %}
              <span class="tag">{{ tag }}</span>
            {% endfor %}
          </div>
          <div class="card-footer">
            <span class="card-date">{{ result.date | date: "%b %Y" }}</span>
            <span class="card-link">Read →</span>
          </div>
        </div>
      </a>
      {% endfor %}
    </div>

    {% else %}
    <div class="empty-state">
      <div class="empty-icon">💡</div>
      <p>Reports coming soon. Check back shortly.</p>
    </div>
    {% endif %}

  </div>
</section>
