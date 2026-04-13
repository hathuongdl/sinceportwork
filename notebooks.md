---
layout: default
title: Notebooks
description: EDA and analysis Jupyter notebooks
---

<div class="page-header">
  <h1>Notebooks</h1>
  <p>Exploratory data analysis and statistical deep-dives</p>
</div>

<section class="section">
  <div class="container">

    {% if site.notebooks.size > 0 %}
    <div class="grid grid--3">
      {% assign notebooks = site.notebooks | sort: 'date' | reverse %}
      {% for notebook in notebooks %}
      <a href="{{ notebook.url | relative_url }}" class="card" style="text-decoration:none;">
        {% if notebook.thumbnail %}
          <img class="card-thumbnail" src="{{ notebook.thumbnail | relative_url }}" alt="{{ notebook.title }}">
        {% else %}
          <div class="card-thumbnail-placeholder">📓</div>
        {% endif %}
        <div class="card-body">
          <div class="card-title">{{ notebook.title }}</div>
          <div class="card-description">{{ notebook.description }}</div>
          <div class="tags">
            <span class="badge badge--notebook">Notebook</span>
            {% for tag in notebook.tags limit: 3 %}
              <span class="tag">{{ tag }}</span>
            {% endfor %}
          </div>
          <div class="card-footer">
            <span class="card-date">{{ notebook.date | date: "%b %Y" }}</span>
            <span class="card-link">Open →</span>
          </div>
        </div>
      </a>
      {% endfor %}
    </div>

    {% else %}
    <div class="empty-state">
      <div class="empty-icon">📓</div>
      <p>Notebooks coming soon. Check back shortly.</p>
    </div>
    {% endif %}

  </div>
</section>
