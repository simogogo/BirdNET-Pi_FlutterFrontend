<p align="center">
  <strong>Please review the <a href="LICENSE">LICENSE</a> and upstream BirdNET-Pi terms before using this project.</strong><br/>
  <strong>Non-commercial use only — this frontend is part of the BirdNET-Pi ecosystem and may not be used to build commercial products.</strong>
</p>

<h1 align="center">BirdNET-Pi Flutter Frontend</h1>

<p align="center">
  A modern, responsive <strong>Flutter Web</strong> interface for <a href="https://github.com/simogogo/BirdNET-Pi">BirdNET-Pi</a> — built for fast browsing across huge acoustic archives, deep species trend &amp; weather analytics, vocalization filtering, and comfortable field use on phones and tablets.
</p>

---

## Overview

This repository holds the Flutter source code behind the web interface bundled with [**simogogo/BirdNET-Pi**](https://github.com/simogogo/BirdNET-Pi). It talks directly to BirdNET-Pi's REST API (`/api/v2`) and replaces the legacy PHP pages for everyday monitoring while keeping direct links to low-level admin tools (phpSysInfo, Tiny File Manager, Adminer, and Web Terminal).

### What It Brings to BirdNET-Pi

- **Fully Responsive Design**: Adapts cleanly from wide desktop monitors down to phone screens, with smooth scrolling tuned for mobile Safari / iOS and virtualized progressive pagination (30 items at a time) for stations with hundreds of thousands of detections.
- **BirdNET+ V3.0 & Vocalization Support**: Full UI controls for BirdNET+ V3.0 models, chunk duration, CPU threads, optional non-avian taxon groups, and the **Western Palearctic (WP) Vocalization ONNX cap** (`Song`, `Flight Call`, `Call`).
- **20 Languages & Customizable Themes**: Built-in localization across 20 languages (`bg`, `de`, `el`, `en`, `es`, `et`, `fi`, `fr`, `hr`, `id`, `it`, `ja`, `nl`, `no`, `pl`, `pt`, `ro`, `ru`, `sl`, `sv`) and user-selectable color themes.
- **Rich Ecological & Weather Analytics**: Interactive daily/weekly/monthly charts with [Open-Meteo](https://open-meteo.com/) weather strips, Long Duration False Color Spectrograms (LDFCS), 24-hour polar Rose Charts, Day/Night Weather Radar, stacked vocalization timelines, and astronomical Sunrise/Sunset density heatmaps.
- **Field-Ready Review & Citizen Science**: Instant audio playback, high-resolution spectrograms, species re-identification, file protection/locking, eBird daily export wizard, CSV exports, and asynchronous ZIP archive management.

---

## Navigation & Discovery

### Side Drawer

The slide-out drawer puts every section within reach: Dashboard, My Species, Trends, Live Audio Stream, Live Spectrogram, Analysis Logs, Data Exports, Settings, System Tools, and dedicated editors for Species Inclusion, Exclusion, and Whitelists.

![Navigation Drawer](docs/storyboard/drawer.png)

---

## Desktop Experience

The desktop layout takes advantage of wider screens for multi-chart comparisons, weather grids, and fast archive inspection.

### Dashboard (Home)

An at-a-glance overview of station activity from top to bottom: all-time, daily, and last-hour counters, recent detections with spectrograms and confidence badges, the **24-hour species activity heatmap** with hourly Open-Meteo weather icons, the **Long Duration False Color Spectrogram (LDFCS)**, and the live **15-second Current Analysis** spectrogram.

![Full Desktop Dashboard](docs/storyboard/home_desktop.png)

### Recordings Archive

Browse detections across three dedicated views:

- **By Date**: Step day by day, grouped either by **species** (with compact vocalization count pills `All | Song | Flight Call | Call` when classified) or chronologically **by hour**. Expanding a species loads detections progressively in batches of 30 with individual vocalization badges.
- **By Species**: Search across your station's entire all-time species list with instant filtering and vocalization summaries.
- **By Period**: Combine species autocomplete, date range, time-of-day window (including cross-midnight overnight ranges for nocturnal migration), and one-tap **vocalization filter chips** (`All`, `Song`, `Flight Call`, `Call`).

| Recordings — By Date (Species Expanded) | Recordings — By Period (With Vocalization Filters) |
| :---: | :---: |
| ![Recordings By Date](docs/storyboard/recordings_date.png) | ![Recordings By Period](docs/storyboard/recordings_period.png) |

### Species Trends & Weather Analytics

Select any species and date range to explore behavioral and seasonal patterns:

- **Species Header & Vocalizations in Period**: Displays species photo, all-time and period statistics, external reference links, and a proportional **Vocalizations in period** bar with interactive filter chips (`All`, `Song`, `Flight Call`, `Call`) that filter all four charts simultaneously.
- **24-Hour Rose Chart & Day/Night Weather Profile**: Compare peak calling hours against a daytime vs. nocturnal weather radar and 6-condition impact grid (Clear, Cloudy, Fog, Rain, Snow, Thunderstorm).
- **Daily Timeline & Sunrise/Sunset Heatmap**: Overlay daily average temperature and wind speed, toggle the daily bar chart between **Total** and **By vocalization** stacked bars, and inspect hourly activity density against calculated astronomical sunrise and sunset curves.

![Trends Overview and Vocalization Breakdown](docs/storyboard/trends_overview.png)

| 24h Rose Chart & Weather Radar | Stacked Daily Timeline & Density Heatmap |
| :---: | :---: |
| ![Trends Rose and Radar](docs/storyboard/trends_charts.png) | ![Trends Timeline and Heatmap](docs/storyboard/trends_timeline_heatmap.png) |

### Charts & Reports

Switch between **Daily**, **Weekly**, and **Monthly** views to review totals, percentage changes, newly detected species chips, hourly Open-Meteo weather icons (temperature, wind direction, and speed), full-species hourly heatmaps, and LDFCS charts.

![Daily Charts and Weather Strip](docs/storyboard/charts_daily.png)

---

## Mobile Experience

Built for comfortable one-handed use in the garden or out in the field. Every section — Dashboard, Recordings, Trends, Charts, and Live Stream — reflows cleanly for narrow screens, and tapping any detection opens a full detail sheet with:

- Species name, detection confidence, and vocalization tag with confidence score
- High-resolution frequency/dBFS spectrogram
- Integrated audio player for immediate verification
- One-tap actions: **Delete**, **Change ID**, **Protect (Lock)**, and **Download**

<p align="center">
  <img src="docs/storyboard/home_mobile.png" width="23%" alt="Mobile Dashboard" />
  <img src="docs/storyboard/recordings_mobile.png" width="23%" alt="Mobile Recordings" />
  <img src="docs/storyboard/detail_sheet_mobile.png" width="23%" alt="Mobile Detection Detail Sheet" />
  <img src="docs/storyboard/trends_mobile.png" width="23%" alt="Mobile Trends" />
</p>

---

## Configuration & System Management

Administrative views are protected by BirdNET-Pi's authentication layer (lock icon in the top bar).

### Basic Settings

Configure the active acoustic model (BirdNET+ V3.0 FP16 / Pruned, V2.4, 6K), optional WP Vocalization tagging and confidence threshold, chunk duration and CPU threads, non-avian taxon classes, station location, database language, BirdWeather token, and Apprise notifications.

![Basic Settings](docs/storyboard/settings_basic.png)

### Advanced Settings

Fine-tune privacy thresholds, automatic disk space purging, per-species clip limits, ALSA audio capture device, channels, overlap, recording/extraction durations, and RTSP audio sharing.

![Advanced Settings](docs/storyboard/settings_advanced.png)

### System Tools

Monitor Raspberry Pi branch/commit status, uptime, disk space, memory, and CPU temperature; restart services, trigger BirdNET-Pi updates, reboot or shut down safely; and jump directly into System Info (phpSysInfo), Tiny File Manager, and Database Maintenance (Adminer).

![System Tools](docs/storyboard/system_tools.png)

---

## Tech Stack

- **Framework**: Flutter Web (Dart SDK `^3.11.0`)
- **State Management & Routing**: `flutter_riverpod`, `go_router`
- **Networking & Media**: `dio`, `just_audio`, `cached_network_image`, Web Audio API (live spectrogram)
- **Data Visualization**: `fl_chart` + custom canvas painters (24h Rose Chart, Sunrise/Sunset Density Heatmap, Hourly Species Heatmap)
- **Internationalization**: Flutter `gen-l10n` (`lib/l10n/app_*.arb`, 20 languages)

---

## Building & Deploying to BirdNET-Pi

1. Install dependencies and regenerate localizations if you edited any `.arb` files:

```bash
flutter pub get
flutter gen-l10n
```

2. Build the production Flutter Web bundle:

```bash
flutter build web
```

3. Compress `main.dart.js` into `main.dart.js.gz` (served automatically by BirdNET-Pi's Caddy server when present):

```bash
dart run tool/compress.dart
```

4. Copy the contents of `build/web/` into your `BirdNET-Pi/homepage/` directory **without deleting** BirdNET-Pi's own backend files (`index.php`, `views.php`, `style.css`, `images/`, `static/`).

---

## License & Credits

This frontend is developed as part of the [**simogogo/BirdNET-Pi**](https://github.com/simogogo/BirdNET-Pi) fork and inherits the open-source, **non-commercial** spirit and terms of the BirdNET-Pi project:

- Original BirdNET-Pi project by [**@mcguirepr89**](https://github.com/mcguirepr89/BirdNET-Pi) ([LICENSE](https://github.com/mcguirepr89/BirdNET-Pi/blob/main/LICENSE))
- Upstream BirdNET-Pi maintenance by [**Nachtzuster**](https://github.com/Nachtzuster/BirdNET-Pi)
- Underlying [BirdNET-Analyzer](https://github.com/kahst/BirdNET-Analyzer) acoustic models by [**@kahst**](https://github.com/kahst) (<a href="https://creativecommons.org/licenses/by-nc-sa/4.0/">CC BY-NC-SA 4.0</a>)

Please review [LICENSE](LICENSE) before redistributing or modifying this repository.
