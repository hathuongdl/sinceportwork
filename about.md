---
layout: default
title: About
description: Business Intelligence Analyst — background, skills, and experience
---

<section class="about-hero">
  <div class="container">
    <div class="about-profile">
      <div class="about-avatar">
        {% if site.author.avatar %}
          <img src="{{ site.author.avatar | relative_url }}" alt="{{ site.author.name }}" class="avatar-image">
        {% else %}
          <div class="avatar-placeholder">HT</div>
        {% endif %}
      </div>
      <div class="about-intro">
        <p class="about-hello">Hello, I'm</p>
        <h1 class="about-name">{{ site.author.name }}</h1>
        <p class="about-title">{{ site.author.title }}</p>
        <p class="about-bio">
          I specialize in transforming raw data into clear narratives that drive business decisions.
          My work spans the full BI pipeline — from data extraction and cleaning, through analysis
          and visualization, to delivering executive-ready reports and strategic insights.
        </p>
        <div class="about-social">
          {% if site.author.linkedin %}
            <a href="{{ site.author.linkedin }}" target="_blank" rel="noopener" class="btn btn--primary">LinkedIn</a>
          {% endif %}
          {% if site.author.github %}
            <a href="{{ site.author.github }}" target="_blank" rel="noopener" class="btn btn--outline">GitHub</a>
          {% endif %}
          {% if site.author.email %}
            <a href="mailto:{{ site.author.email }}" class="btn btn--outline">Email</a>
          {% endif %}
        </div>
      </div>
    </div>
  </div>
</section>

<section class="section">
  <div class="container about-body">

    <div class="about-col">
      <span class="section-label">Skills</span>
      <h2>Core Skills</h2>

      <div class="skill-group">
        <h4>Languages & Querying</h4>
        <ul class="skill-list">
          <li>SQL (PostgreSQL, MySQL, BigQuery)</li>
          <li>Python (Pandas, NumPy, Matplotlib, Seaborn)</li>
          <li>R (tidyverse, ggplot2)</li>
        </ul>
      </div>

      <div class="skill-group">
        <h4>Visualization & BI Tools</h4>
        <ul class="skill-list">
          <li>Tableau</li>
          <li>Power BI</li>
          <li>Looker / Looker Studio</li>
          <li>Excel / Google Sheets</li>
        </ul>
      </div>

      <div class="skill-group">
        <h4>Analysis & Methods</h4>
        <ul class="skill-list">
          <li>Exploratory Data Analysis (EDA)</li>
          <li>Cohort & Funnel Analysis</li>
          <li>A/B Testing</li>
          <li>Customer Segmentation</li>
          <li>Time-series Analysis</li>
        </ul>
      </div>

      <div class="skill-group">
        <h4>Data Engineering & Platforms</h4>
        <ul class="skill-list">
          <li>dbt</li>
          <li>Google BigQuery</li>
          <li>AWS Redshift</li>
          <li>Airflow (basics)</li>
          <li>Git / GitHub</li>
        </ul>
      </div>
    </div>

    <div class="about-col">
      <span class="section-label">Career</span>
      <h2>Work Experience</h2>

      <div class="timeline">
        {% for item in site.experience %}
        <div class="timeline-item">
          <div class="timeline-marker{% if item.type == 'education' %} timeline-marker--education{% endif %}"></div>
          <div class="timeline-content">
            <div class="timeline-period">{{ item.period }}</div>
            <h3 class="timeline-role">{{ item.role }}</h3>
            <p class="timeline-company">{{ item.company }}{% if item.type != 'education' %} · {{ item.type }}{% endif %}</p>
            {% if item.location %}<p class="timeline-location">{{ item.location }}</p>{% endif %}
            {% if item.bullets.size > 0 %}
            <ul class="timeline-bullets">
              {% for bullet in item.bullets %}
              <li>{{ bullet }}</li>
              {% endfor %}
            </ul>
            {% endif %}
            {% if item.tags.size > 0 %}
            <div class="tags">
              {% for tag in item.tags %}
                <span class="tag">{{ tag }}</span>
              {% endfor %}
            </div>
            {% endif %}
          </div>
        </div>
        {% endfor %}
      </div>
    </div>

  </div>
</section>
