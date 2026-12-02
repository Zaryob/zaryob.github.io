---
layout: default
title: Oku
subtitle: 28 günlük Türkçe okuma antrenmanı, anlama soruları ve sözcük oyunları.
description: "Oku, anlamadan ödün vermeden akıcı okuma alışkanlığı kazandıran 28 günlük çevrimdışı Türkçe okuma antrenmanı ve dikkat oyunları uygulamasıdır."
lang: tr
translation_key: page-oku
permalink: /projeler/oku/
---

<div style="display:flex; align-items:center; gap:20px; flex-wrap:wrap; margin:0 0 24px;">
  <img src="{{ '/assets/img/projects/oku-icon.webp' | relative_url }}" alt="Oku uygulama simgesi" width="88" height="88" style="border-radius:20px; border:1px solid var(--line); flex-shrink:0;" decoding="async">
  <div style="flex:1; min-width:240px;">
    <p class="page-intro" style="margin:0 0 12px;"><strong>Oku</strong>, Türkçe okuma hızını kavrama oranıyla birlikte takip eden 28 günlük bir okuma planı sunar. Hesap açma ve reklam içermez; tüm okuma geçmişi ve kişisel kütüphane cihazda çevrimdışı saklanır.</p>
    <div class="project-detail__actions">
      <a class="site-button site-button--accent" href="{{ '/projeler/oku/gizlilik/' | relative_url }}">Gizlilik ve içerik politikaları <span aria-hidden="true">→</span></a>
      <a class="site-button" href="mailto:zaryob.dev@gmail.com">Destek · zaryob.dev@gmail.com <span aria-hidden="true">↗</span></a>
      <a class="site-button" href="{{ '/projeler/#mobile' | relative_url }}">Mobil uygulamalar <span aria-hidden="true">→</span></a>
    </div>
  </div>
</div>

## 28 Günlük Okuma Planı ve E-WPM {#plan}

Oku, okuma hızını tek başına bir hedef olarak ele almaz. Başlangıç ölçümünde hem okuma hızı (kelime/dakika) hem de anlama sorularındaki doğruluk oranı ölçülerek **E-WPM (Etkili Kelime/Dakika)** değeri hesaplanır. Dört aşamalı (4 × 7 gün) program boyunca haftalık ölçümlerle gelişim bu birleşik ölçüt üzerinden izlenir.

- **Bugün ekranı:** Her gün kısa bir görsel dikkat ısınması, günün okuma parçası ve kavrama sorularından oluşan yapılandırılmış bir oturum sunar.
- **Bonus · Fener Hattı:** Günün antrenmanı tamamlandığında, plana bağlı sözcük ipuçlu rota oyunu bölümü açılır.

## Uygulama Bölümleri {#bolumler}

### Okuma Kütüphanesi ve Okuma Motorları {#kutuphane}

- **Özgün Türkçe seçki:** Bilim, edebiyat, kent kültürü ve zanaat başlıklarında yerleşik [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/deed.tr) Türkçe metinler içerir.
- **Sayfa, satır izleyici ve RSVP görünümü:** Klasik sayfa okumasının yanında satır kılavuzu ve Türkçe hece/fonotaktik yapısına göre odak noktasını hizalayan tek sözcüklü RSVP okuma motoru sunar.
- **Kişisel kütüphane:** Kendi yazdığınız veya kamu malı / CC0 kapsamındaki metinleri panodan yapıştırarak cihazınızdaki kişisel kütüphaneye ekleyebilirsiniz.

### Oyunlar ve Okuma Parkuru {#oyunlar}

- **Fener Hattı:** Mürekkep sayfası üzerinde sözcük ve anlam ipuçlarını değerlendirerek doğru rotayı seçtiğiniz bölüm tabanlı oyun.
- **Türkçe Okuma Parkuru:** Göz sıçraması, çevresel algı ve sözcük tanıma hızını çalıştıran 8 egzersizli, 40 seviyeli uyarlanabilir parkur.
- **Dikkat ve sözcük oyunları:** Kelime Yağmuru, Cümle Kurma ve Anlam Eşleştirme dahil 12 kısa bilişsel egzersiz.

### İlerleme ve Erişilebilirlik {#erisebilirlik}

- **Ölçüm geçmişi:** Tamamlanan okuma oturumları, haftalık E-WPM karşılaştırmaları ve oyun kayıtları tek ekranda listelenir.
- **Okuma konforu:** Hareket azaltma (`disableAnimations`), yüksek kontrast, yazı tipi ve boyutu ayarları, ekran molası sayacı ve rahat tempo modu desteklenir.

## Teknik Bilgiler ve Veri İlkeleri {#teknik}

| Alan | Detay |
| :--- | :--- |
| **Uygulama adı** | oku |
| **Android paket kimliği** | `io.github.zaryob.oku` |
| **Platform ve kategori** | Android (Telefon ve Tablet) · Eğitim |
| **Çalışma modu** | Tamamen çevrimdışı (Android yayın paketi internet izni istemez) |
| **Veri saklama** | Cihaz içi özel depolama; JSON dışa aktarma ve tek adımda sıfırlama |
| **Reklam ve izleyiciler** | Reklam, hesap zorunluluğu ve üçüncü taraf analitik izleyicisi yoktur |
| **İletişim ve destek** | [zaryob.dev@gmail.com](mailto:zaryob.dev@gmail.com) |

Uygulamanın veri işleme, pano kullanımı, saklama/silme kuralları ve içerik lisansları hakkında ayrıntılı bilgi için [Gizlilik ve İçerik Politikaları]({{ '/projeler/oku/gizlilik/' | relative_url }}) sayfasını inceleyebilirsiniz.
