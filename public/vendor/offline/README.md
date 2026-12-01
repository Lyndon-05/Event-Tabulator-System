# Locally hosted browser dependencies

These files replace the previously externally hosted scripts and fonts. Keep the license files alongside the distributed assets.

- Tailwind CSS browser build 3.4.17 (same version as the former CDN endpoint)
- Alpine.js 3.15.8
- Lucide 1.84.0
- Chart.js 4.5.1
- DM Sans v17 and Manrope v23, Google Fonts WOFF2 subsets

Tailwind's browser build is intentionally retained to preserve runtime utility generation, including dynamic Blade and Alpine classes. This requires no internet connection but is not a production-optimized CSS build.