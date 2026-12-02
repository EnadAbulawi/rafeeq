# Startup and direct Quran entry — 2026-12-02

- Startup shows only the Rafeeq book mark and name, with no artificial minimum
  delay. Native Android launch backgrounds and the iOS launch storyboard use the
  same branding. The Flutter startup screen covers local data preparation.
- Quran metadata and the first page font initialize alongside local content and
  storage. Startup waits at most four seconds for the optional Quran warmup; a
  failed or slow font task does not prevent the rest of the app from opening.
- Home greets the user first, followed by an Arabic Umm al-Qura Hijri date based
  on the device's local calendar day. Existing periodic date refresh is retained.
- Visible Quran index/search targets, the saved position, and neighboring reading
  pages are prefetched in a single background worker with a bounded queue. The app
  does not load all 604 page fonts during startup.
- All application entry points prepare the destination before pushing the reader.
  A ready page renders immediately, bypassing FutureBuilder's initial waiting
  frame. A small cover is retained only for uncached page turns so missing-font
  glyphs never appear; the previous preparation card/text is removed.
- The dedicated about/sources page is removed. Inline dhikr references, the Tanzil
  attribution, in-app license notices and repository notices remain intact.

Automated verification covers Hijri date conversion/day rollover, centered splash
branding, the first reader layout for a cold destination and the existing reader,
audio, persistence and accessibility regressions. Native launch appearance and
physical-device timings require a fresh device build; no APK is built by default.
