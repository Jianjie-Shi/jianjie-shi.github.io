---
layout: archive
title: "Sitemap"
permalink: /sitemap/
author_profile: true
---

## Pages

- [About]({{ '/' | relative_url }})
- [Publications]({{ '/publications/' | relative_url }})
- [Working Papers]({{ '/working-papers/' | relative_url }})
- [Talks]({{ '/talks/' | relative_url }})
- [Teaching]({{ '/teaching/' | relative_url }})
- [Curriculum Vitae]({{ '/cv/' | relative_url }})

## Publications

{% for post in site.publications reversed %}
- [{{ post.title }}]({{ post.url | relative_url }})
{% endfor %}

## 中文页面

{% for link in site.data.navigation.zh %}
- [{{ link.title }}]({{ link.url | relative_url }})
{% endfor %}
