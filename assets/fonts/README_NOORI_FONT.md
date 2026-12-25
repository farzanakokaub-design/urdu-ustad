# Optional Jameel Noori Nastaleeq Font Drop-In Guide

## Why we bundled Mehr Nastaliq & Noto Nastaliq Urdu first
To make **اردو اُستاد** immediately **100% Google Play Store commercially safe** with zero copyright risk:
1. **`MehrNastaliqWeb.ttf`** *(Default)* — Authentic Pakistani Lahori Nastaliq calligraphy (ITU Lahore / Mehr Type), licensed under **CC BY-SA 4.0** (free for commercial & Play Store distribution with attribution). Only **130 KB**!
2. **`NotoNastaliqUrdu-Regular.ttf` / `Bold.ttf`** — Google Fonts Nastaliq Urdu, licensed under **SIL Open Font License 1.1** (100% free for commercial redistribution).

## How to add Jameel Noori Nastaleeq (if you confirm redistribution license)
> Note: Jameel Noori Nastaleeq is widely shared for personal use, so please verify commercial app-bundling permission from the font rights holder before publishing a commercial app on Google Play.

1. Place `JameelNooriNastaleeq.ttf` in this folder (`assets/fonts/`).
2. Uncomment the `JameelNooriNastaleeq` block in `pubspec.yaml`:
   ```yaml
   - family: JameelNooriNastaleeq
     fonts:
       - asset: assets/fonts/JameelNooriNastaleeq.ttf
   ```
3. Add a third option in `UrduFontChoice` inside `lib/theme/app_theme.dart`:
   ```dart
   noori(
     family: 'JameelNooriNastaleeq',
     urduName: 'جمیل نوری نستعلیق',
     subtitle: 'کلاسک نوری نستعلیق رسم الخط',
     licenseTag: 'Custom License',
   ),
   ```
4. Rebuild the release bundle (`flutter build appbundle --release`).
