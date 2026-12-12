---
title: Research
lang: en
nav:
  order: 1
  tooltip: Published works
---

# {% include icon.html icon="fa-solid fa-microscope" %}Research

Our research focuses on cyberspace mapping, Internet architecture, programmable networks, and high-performance computing. Our results have been published in SIGCOMM, USENIX ATC, USENIX Security, NSDI, ToN, TMC, INFOCOM, TPDS, NDSS, Computer Networks, ICNP, and other top journals and conferences.

<nav class="research-nav">
{% for area in site.data.research_areas %}
  <a href="#{{ area.id }}">{{ area.name }}</a>
{% endfor %}
</nav>

{% include section.html %}

{% include search-box.html %}

{% include search-info.html %}

{% assign citation_list = site.data.citations | where_exp: "citation", "citation.research_hidden != true" | sort: "date" | reverse %}

{% for area in site.data.research_areas %}

{% include section.html %}

<h2 id="{{ area.id }}">{{ area.name }}</h2>

{{ area.description }}

{% assign works = citation_list | where: "research_area", area.id %}

{% for work in works %}
{% include citation.html citation=work style="rich" %}
{% endfor %}

{% endfor %}