---
title: 研究
lang: zh
nav:
  order: 1
  tooltip: 论文发表
---

# {% include icon.html icon="fa-solid fa-microscope" %}研究

团队主要研究方向包括：网络空间测绘、互联网体系结构、可编程网络、高性能计算等。研究成果发表在 SIGCOMM、USENIX ATC、USENIX Security、NSDI、ToN、TMC、INFOCOM、TPDS、NDSS、Computer Networks、ICNP 等国际顶级期刊/会议。

<nav class="research-nav">
{% for area in site.data.research_areas %}
  <a href="#{{ area.id }}">{{ area.name_zh | default: area.name }}</a>
{% endfor %}
</nav>

{% include section.html %}

{% include search-box.html %}

{% include search-info.html %}

{% assign citation_list = site.data.citations | where_exp: "citation", "citation.research_hidden != true" | sort: "date" | reverse %}

{% for area in site.data.research_areas %}

{% include section.html %}

<h2 id="{{ area.id }}">{{ area.name_zh | default: area.name }}</h2>

{{ area.description_zh | default: area.description }}

{% assign works = citation_list | where: "research_area", area.id %}

{% for work in works %}
{% include citation.html citation=work style="rich" %}
{% endfor %}

{% endfor %}
