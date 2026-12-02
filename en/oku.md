---
layout: default
title: Oku
subtitle: A 28-day Turkish reading plan, comprehension questions and word games.
description: "Oku is an offline 28-day Turkish reading trainer and attention games app designed to build reading fluency without sacrificing comprehension."
lang: en
translation_key: page-oku
translation_of: /projeler/oku/
permalink: /en/projects/oku/
---

<div style="display:flex; align-items:center; gap:20px; flex-wrap:wrap; margin:0 0 24px;">
  <img src="{{ '/assets/img/projects/oku-icon.webp' | relative_url }}" alt="Oku application icon" width="88" height="88" style="border-radius:20px; border:1px solid var(--line); flex-shrink:0;" decoding="async">
  <div style="flex:1; min-width:240px;">
    <p class="page-intro" style="margin:0 0 12px;"><strong>Oku</strong> offers a structured 28-day Turkish reading plan that tracks reading speed alongside comprehension. It requires no account, contains no ads and keeps your reading history and personal library offline on your device.</p>
    <div class="project-detail__actions">
      <a class="site-button site-button--accent" href="{{ '/en/projects/oku/privacy/' | relative_url }}">Privacy and content policies <span aria-hidden="true">→</span></a>
      <a class="site-button" href="mailto:zaryob.dev@gmail.com">Support · zaryob.dev@gmail.com <span aria-hidden="true">↗</span></a>
      <a class="site-button" href="{{ '/en/projects/#mobile' | relative_url }}">Mobile applications <span aria-hidden="true">→</span></a>
    </div>
  </div>
</div>

## 28-Day Reading Plan and E-WPM {#plan}

Oku treats speed and comprehension together rather than pushing raw words-per-minute alone. An initial baseline combines reading speed with comprehension accuracy to calculate **E-WPM (Effective Words Per Minute)**. Across four 7-day stages, weekly check-ins measure progress through that combined metric.

- **Today view:** Each day brings a brief visual warm-up, a curated Turkish reading passage and comprehension questions.
- **Bonus · Fener Hattı:** Completing the daily workout unlocks the connected route-puzzle chapter for that day.

## Inside the App {#sections}

### Reading Library and Engines {#library}

- **Original Turkish collection:** Built-in [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) Turkish passages across science, literature, urban life and craft.
- **Page, line pacer and RSVP modes:** Read in a classic editorial page view, with a guided line pacer, or with a single-word RSVP engine tuned for Turkish syllable and phonotactic structure.
- **Personal library:** Paste texts you wrote yourself or public-domain / CC0 passages from the clipboard into a local library stored only on your device.

### Word Games and Reading Track {#games}

- **Fener Hattı:** A chapter-based route game played on an ink-dark page using lexical and semantic clues.
- **Turkish Reading Track:** An adaptive 8-exercise, 40-level track practising saccades, peripheral span and word recognition.
- **Attention and word games:** Twelve focused cognitive exercises including Word Rain, Sentence Builder and Meaning Match.

### Progress and Accessibility {#accessibility}

- **Session history:** Review completed reading sessions, weekly E-WPM assessments and game records in one place.
- **Reading comfort:** Supports reduced motion (`disableAnimations`), high contrast, adjustable font family and size, break timers and a relaxed pace mode.

## Technical Summary and Data Principles {#technical}

| Field | Details |
| :--- | :--- |
| **App name** | oku |
| **Android package ID** | `io.github.zaryob.oku` |
| **Platform & category** | Android (Phone and Tablet) · Education |
| **Network access** | Fully offline (the Android release package requests no internet permission) |
| **Data storage** | App-private device storage with clipboard JSON export and one-tap reset |
| **Ads & trackers** | No ads, no account requirement and no third-party analytics trackers |
| **Support contact** | [zaryob.dev@gmail.com](mailto:zaryob.dev@gmail.com) |

Read the full data-handling, clipboard, retention/deletion and content licensing terms on the [Privacy and Content Policies]({{ '/en/projects/oku/privacy/' | relative_url }}) page.
