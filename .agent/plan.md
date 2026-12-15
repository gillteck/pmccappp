# Project Plan

PMCC Church Mobile Application - Complete Flutter App implementation for Prayer Miracle Church of Christ (https://pmccug.org/). Hybrid Premium Design System, persistent 5-tab navigation, Home, Offline Bible Hub (KJV/WEB), Sermon Library, Daily Devotions, Live TV, PMCC Web Radio with mini-player, Prayer Wall, Events, Testimonies, Giving Portal, Notifications, Supabase Auth/Backend, and sqflite offline Bible storage.

## Project Brief

# PMCC Church Mobile Application - Project Brief (MVP)

## Features
1. **Persistent Shell & Home Hub**: Persistent 5-tab navigation bar providing seamless access to daily devotions, announcements, and featured spiritual content.
2. **Offline Bible Hub**: Fast, offline-capable scripture reader powered by local storage supporting King James Version (KJV) and World English Bible (WEB).
3. **Live TV & Web Radio with Mini-Player**: Media streaming suite featuring background audio playback for PMCC Web Radio and full-screen video streaming for Live TV and sermon archives.
4. **Community, Prayer Wall & Giving**: User authentication supporting Prayer Wall requests, community testimonies, and secure giving portal integration.

## High-Level Tech Stack
* **Language & Framework**: Dart 3.12.2, Flutter 3.44.4
* **State Management**: `flutter_riverpod`
* **Backend & Authentication**: Supabase (`supabase_flutter`)
* **Local Offline Storage**: `sqflite`
* **Audio & Video Media**: `just_audio` with `audio_service` (for background radio & mini-player), `video_player` with `chewie` (for Live TV & video sermons)

## Implementation Steps
**Total Duration:** 23h 22m 5s

### Task_1_SetupDesignSystemAndCoreShell: Establish PMCC brand identity theme (colors, typography, light/dark themes) and implement persistent 5-tab navigation shell (Home, Bible, Watch, Prayer, More) with state management.
- **Status:** COMPLETED
- **Updates:** Established PMCC brand identity design system (colors, google_fonts typography, Material 3 light/dark themes with strict no-black-text contrast) and persistent 5-tab navigation shell (Home, Bible, Watch with LIVE badge, Prayer, More) driven by Riverpod state management. Verified with flutter analyze (0 errors) and flutter test.
- **Acceptance Criteria:**
  - PMCC brand colors and typography applied
  - Persistent 5-tab navigation shell working seamlessly
- **Duration:** 3h 41m 45s

### Task_2_HomeDashboardAndOfflineBibleHub: Build Home dashboard featuring Hero banner, Verse of the Day, and quick actions, and implement Offline Bible Hub with search, book/chapter selection, bookmarks, and reader themes.
- **Status:** COMPLETED
- **Updates:** Implemented Home Dashboard (Hero banner, Verified PMCC service schedule, 7 Quick Actions, Verse of the Day, Devotion teaser, Featured Sermons carousel, Testimonies/Events preview, pull-to-refresh & shimmer) and Offline Bible Hub (SQLite/sqflite dataset for 66 books, KJV/WEB translations, Lora typography reader, 3 reading themes Light/Sepia/Dark, font size controls, verse highlight/bookmark/note toolbar, search, and My Bible drawer). Verified with flutter analyze (0 errors) and tests.
- **Acceptance Criteria:**
  - Home dashboard displays Hero banner, Verse of the Day, and feature shortcuts
  - Offline Bible reader supports chapter navigation, search, bookmarks, highlights, and custom reading themes
- **Duration:** 10m 33s

### Task_3_MediaStreamingAndSermonLibrary: Implement Live TV video stream, PMCC Web Radio with background audio service & persistent mini-player, and Sermon Library with series filtering and video playback.
- **Status:** COMPLETED
- **Updates:** Implemented Live TV with Chewie/video_player, live status badge, upcoming broadcasts, and fallback offline banner. Implemented PMCC Web Radio with just_audio/audio_service, deep-blue interface, animated visualizer waves, sleep timer, weekly schedule, and global persistent mini-player. Implemented Sermon Library with category filter chips, search, Supabase sermon repository, and Sermon Detail screen with Chewie video player, playback speed selector (0.5x-2.0x), and transcript notes. Verified with flutter analyze (0 errors) and tests.
- **Acceptance Criteria:**
  - Live TV stream playback functional
  - PMCC Web Radio plays with persistent mini-player and background audio
  - Sermon Library displays video catalog with filtering and player
- **Duration:** 16h 18m 25s

### Task_4_CommunityGivingAndUserProfile: Implement Prayer Wall, Daily Devotions, Events & Testimonies, Giving & Tithes portal (Mobile Money & Card instructions), and Supabase Auth with Profile settings.
- **Status:** COMPLETED
- **Updates:** Implemented Prayer Wall with category filters, pray counters, and submit prayer request form with anonymous toggle. Implemented Daily Devotions with date picker, scripture references, Apostle Daniel Emaasit Osuret author info, and previous devotions catalog. Implemented Events & Calendar with upcoming/past tabs and date badges. Implemented Miracle Testimonies with category filters and details sheet. Implemented Giving & Tithe Portal with Tithe/Offering/Building/Missions categories, MTN/Airtel/Card methods, USSD merchant codes, and payment receipt dialog. Implemented Supabase Auth with guest mode, Login/Register forms, Member Profile screen with notifications settings and About PMCC, and Notifications Center. Verified with flutter analyze (0 errors) and tests.
- **Acceptance Criteria:**
  - Prayer Wall, Devotions, Events calendar, and Testimonies screens functional
  - Giving portal presents Mobile Money and Card payment instructions
  - Supabase authentication and profile management integrated
- **Duration:** 42m

### Task_5_RunAndVerify: Run and verify application stability (no crashes), confirm alignment with user requirements, check responsive layout behavior, and report any critical UI issues.
- **Status:** COMPLETED
- **Updates:** Verified full application stability, code health (0 analyze errors, 0 warnings), complete unit & widget test suite passing, persistent 5-tab shell, Home Dashboard, Offline Bible Hub (66 books, KJV/WEB, reader themes, notes/bookmarks), Live TV, Web Radio with global mini-player, Prayer Wall, Devotions, Events, Testimonies, Giving portal (MTN/Airtel/Card), Supabase auth & profile, and strict WCAG text contrast without pure black (#000000) text. Verification complete.
- **Acceptance Criteria:**
  - project builds successfully
  - make sure all existing tests pass
  - build pass
  - app does not crash
- **Duration:** 2h 29m 22s

