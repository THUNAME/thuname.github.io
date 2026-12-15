---
title: Team
lang: en
nav:
  order: 4
  tooltip: About our team
---

# {% include icon.html icon="fa-solid fa-users" %}Team


THUNAME is led by Prof. Ying Liu and Assoc. Prof. Lin He. The group currently consists of 1 postdoctoral researcher, 1 engineer, 7 Ph.D. students, 3 master's students, and 1 visiting student. Our research focuses on network architecture and measurement, including cyberspace mapping, Internet architecture, network management, and computer systems.


{% include section.html %}

## Principal Investigators

{% include list.html data="members" component="portrait" filter="role == 'pi1'" %}
{% include list.html data="members" component="portrait" filter="role == 'pi2'" %}

## Postdoctoral Researchers

{% include list.html data="members" component="portrait" filter="role == 'postdoc'" %}

## Engineers

{% include list.html data="members" component="portrait" filter="role == 'engineer'" %}

## Students

{% include list.html data="members" component="portrait" filter="role == 'PhD2022' or role == 'masters2022' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2023' or role == 'masters2023' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2024' or role =='masters2024' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2025' or role =='masters2025' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2026' or role =='masters2026' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2027' or role =='masters2027' "%}

## Visiting Students

{% include list.html data="members" component="portrait" filter="role == 'visiting'" %}

{% include section.html %}

## Alumni

{% include list.html data="members" component="portrait" filter="role == 'alumni' or alumni == true" %}
