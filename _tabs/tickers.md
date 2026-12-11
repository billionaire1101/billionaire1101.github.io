---
title: 종목
icon: fas fa-chart-line
order: 3
---

{% assign ticker_posts = site.posts | where_exp: "p", "p.ticker" %}
{% assign groups = ticker_posts | group_by: "ticker" | sort: "name" %}

{% if groups.size == 0 %}
아직 종목별 글이 없습니다. 글의 front matter에 `ticker`를 적으면 여기에 모입니다.
{% endif %}

{% for g in groups %}
## {{ g.name }}{% if g.items.first.company %} · {{ g.items.first.company }}{% endif %}

{% for p in g.items %}
- {{ p.date | date: "%Y-%m-%d" }} [{{ p.title }}]({{ p.url | relative_url }}) <small>{{ p.categories | first }}</small>
{% endfor %}
{% endfor %}
