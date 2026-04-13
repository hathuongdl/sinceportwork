---
layout: default
title: Visuals
description: Dashboards and data visualizations
---

<div class="page-header">
  <h1>Visuals</h1>
  <p>Dashboards, charts, and interactive visualizations</p>
</div>

<section class="section">
  <div class="container">

    {% if site.visuals.size > 0 %}
    <div class="grid grid--3">
      {% assign visuals = site.visuals | sort: 'date' | reverse %}
      {% for visual in visuals %}
      <a href="{{ visual.url | relative_url }}" class="card" style="text-decoration:none;">
        {% if visual.thumbnail %}
          <img class="card-thumbnail" src="{{ visual.thumbnail | relative_url }}" alt="{{ visual.title }}">
        {% else %}
          <div class="card-thumbnail-placeholder">📊</div>
        {% endif %}
        <div class="card-body">
          <div class="card-title">{{ visual.title }}</div>
          <div class="card-description">{{ visual.description }}</div>
          <div class="tags">
            <span class="badge badge--visual">Visual</span>
            {% for tag in visual.tags limit: 3 %}
              <span class="tag">{{ tag }}</span>
            {% endfor %}
          </div>
          <div class="card-footer">
            <span class="card-date">{{ visual.date | date: "%b %Y" }}</span>
            <span class="card-link">View →</span>
          </div>
        </div>
      </a>
      {% endfor %}
    </div>

    {% else %}
    <div class="empty-state">
      <div class="empty-icon">📊</div>
      <p>Visuals coming soon. Check back shortly.</p>
    </div>
    {% endif %}

  </div>
</section>
