---
translation_key: page-projeler
lang: tr
layout: default
title: Projeler
title_i18n: Projects
permalink: /projeler/
description: "Süleyman Poyraz'ın uygulamaları, sistem yazılımı, teknik belgeleri ve 9base'de korunan tarihsel açık kaynak çalışmaları."
---
<p class="projects-apps-note">Telefon ve tablet uygulamaları için: <a href="{{ '/uygulamalar/' | relative_url }}">Uygulamalar <span aria-hidden="true">→</span></a></p>
<p class="page-intro">Paket yönetimi, sistem yazılımı, ağ analizi ve yerel uygulamalar üzerine güncel ve tarihsel çalışmalarım.</p>
<nav class="project-navigation" aria-label="Proje kategorileri">
  <ul>
    <li><a href="#one-cikan">Öne çıkan projeler</a></li>
    <li><a href="#kucuk-katkilar">Küçük katkılar</a></li>{% for group in site.data.project_groups %}
    <li><a href="#{{ group.id }}">{{ group.title }}</a></li>{% endfor %}
    <li><a href="#kaynak-arsivi">9base kaynak arşivi</a></li>
  </ul>
</nav>
<section class="project-group" id="one-cikan" aria-labelledby="featured-heading">
  <h2 id="featured-heading">Öne çıkan projeler</h2>
  {% assign featured_projects = site.data.projects | where: "featured", true %}
  {% for project in featured_projects %}{% include project-detail.html project=project %}{% endfor %}
</section>
<section class="project-group" id="kucuk-katkilar" aria-labelledby="smaller-heading">
  <h2 id="smaller-heading">Küçük katkılar</h2>
  {% assign smaller_projects = site.data.projects | where_exp: "project", "project.featured != true" %}
  {% for group in site.data.project_groups %}
    {% assign grouped_projects = smaller_projects | where: "group", group.id %}
    {% if grouped_projects.size > 0 %}
  <section class="project-group" id="{{ group.id }}" aria-labelledby="group-{{ group.id }}">
    <h3 id="group-{{ group.id }}">{{ group.title }}</h3>
    <p>{{ group.intro }}</p>
    {% if group.id == 'history' %}<p>Ana hesabım <a href="https://github.com/Zaryob">Zaryob</a> ile geçmiş çalışmalarımı ve kaynak arşivlerini topladığım <a href="https://github.com/9base">9base</a> bu hikâyenin iki parçası. Bir depoyu 9base’e taşımam, onun geçmişini ya da özgün yazarlarını değiştirmiyor. Aşağıdaki tarihsel projeler, bugün bakımını üstlendiğim ürünler olarak sunulmuyor.</p>{% endif %}
    {% for project in grouped_projects %}{% include project-detail.html project=project %}{% endfor %}
  </section>
    {% endif %}
  {% endfor %}
</section>
<section class="project-group" id="kaynak-arsivi" aria-labelledby="archive-heading">
  <h2 id="archive-heading">9base kaynak arşivi</h2>
  <p>9base’de, yerel geliştirme geçmişimin yanında kullandığım veya incelemek için sakladığım upstream kaynaklar da var. Bunlar bütünüyle bana ait projeler olarak listelenmiyor; özgün ekiplerin çalışmaları, depo içindeki provenance notları ve yerel değişiklikleriyle birlikte okunmalı.</p>
  <ul>
    <li><a href="https://github.com/9base/Tinkerboard2-kernel">Tinker Board 2 / RK3399 platform ailesi</a>: kernel, U-Boot, Buildroot, Debian/rootfs ve manifest kaynakları. Vendor yazılımı korunuyor; yerel README deneyi ve sınırlı Debian düzeltmesi kendi notlarında açıklanıyor.</li>
    <li><a href="https://github.com/9base/licensecc">Open License Manager ailesi</a>: licensecc, generator, bağımlılıklar ve örnekler. Upstream lisanslama araçlarının kaynak arşivi.</li>
    <li><a href="https://github.com/9base/jsbsim">JSBSim çalışma kopyası</a>: JSBSim ekibinin uçuş dinamiği yazılımı; tarihsel yerel C130 model ayarı ayrı belgeleniyor.</li>
    <li><a href="https://github.com/9base/gdb-dashboard">gdb-dashboard çalışma kopyası</a>: upstream debugger aracı; korunmuş kopya ve bakım bağlamı README’de.</li>
  </ul>
  <p><a href="https://github.com/9base">9base koleksiyonunun tamamı <span aria-hidden="true">↗</span></a></p>
</section>
