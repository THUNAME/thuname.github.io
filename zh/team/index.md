---
title: 团队
lang: zh
nav:
  order: 4
  tooltip: 课题组成员
---

# {% include icon.html icon="fa-solid fa-users" %}团队


清华大学网络体系结构与测量研究组（THUNAME）目前由刘莹研究员、何林副研究员负责，组内共有博士后1名、工程师1名、博士生7名、硕士生3名、访问学生1名。我们致力于研究网络体系结构与测量技术，并以此为基础，开展网络空间测绘、互联网体系结构、网络管理、计算机系统等方面的研究。


{% include section.html %}

## 课题组负责人

{% include list.html data="members" component="portrait" filter="role == 'pi1'" %}
{% include list.html data="members" component="portrait" filter="role == 'pi2'" %}

## 博士后

{% include list.html data="members" component="portrait" filter="role == 'postdoc'" %}

## 工程师

{% include list.html data="members" component="portrait" filter="role == 'engineer'" %}

## 学生

{% include list.html data="members" component="portrait" filter="role == 'PhD2022' or role == 'masters2022' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2023' or role == 'masters2023' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2024' or role =='masters2024' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2025' or role =='masters2025' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2026' or role =='masters2026' "%}
{% include list.html data="members" component="portrait" filter="role == 'PhD2027' or role =='masters2027' "%}

## 访问学生

{% include list.html data="members" component="portrait" filter="role == 'visiting'" %}

{% include section.html %}

## 毕业生

{% include list.html data="members" component="portrait" filter="role == 'alumni' or alumni == true" %}
