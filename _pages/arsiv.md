---
translation_key: page-arsiv
lang: tr
layout: page
title: Arşiv
description: "Süleyman Poyraz’ın yazılarının yıllara göre sıralı tam arşivi."
subtitle: Geçmişe doğru neler yazdığım...
permalink: /arsiv/
image: "/assets/img/pages/archive-bg.jpg"
image_hash: "cc30914dbb849385dc6c0bf877626671"
---
  
<div class="reading-column">
<section id="archive">
{% assign months = "Ocak|Şubat|Mart|Nisan|Mayıs|Haziran|Temmuz|Ağustos|Eylül|Ekim|Kasım|Aralık" | split: "|" %}
{% assign turkish_posts = site.posts | where_exp: "post", "post.lang != 'en'" %}
{% assign grouped_by_year = turkish_posts | group_by_exp: "post", "post.date | date: '%Y'" %}
{% for year in grouped_by_year %}
  <h2>{{ year.name }}</h2>
  
  {% assign grouped_by_month = year.items | group_by_exp: "post", "post.date | date: '%-m' | minus: 1 " %}
  <ul>
  {% for month in grouped_by_month %}
    <h3>{{ months[month.name] }}</h3>
    <ul>
      {% for post in month.items %}
        {% assign m = post.date | date: "%-m" | minus: 1 %}<li class="arch-list"> <time datetime="{{ post.date | date: '%Y-%m-%d' }}"><span aria-hidden="true">{{ post.date | date: "%d" }}</span><span class="console-sr-only">{{ post.date | date: "%d" }} {{ months[m] }} {{ post.date | date: "%Y" }}</span></time> &raquo; <a href="{{site.baseurl}}{{ post.url }}">{{ post.title }}</a> </li>
      {% endfor %}
    </ul>
  {% endfor %}
  </ul>
{% endfor %}
</section>
</div>
