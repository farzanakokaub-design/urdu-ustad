# Google Play Store Publishing Guide — اردو اُستاد (Urdu Ustad)

## 1. Store Listing Copy

- **App Name (Urdu / English):** `اردو اُستاد — Learn Urdu 1–8` (29 chars, under 30-char Play limit)
- **Short Description (EN):** Colorful Urdu teacher app for Class 1–8 in Nastaliq with games, quizzes & cards.
- **Short Description (UR):** جماعت اول تا ہشتم کے لیے رنگین اردو اُستاد ایپ — نستعلیق میں اسباق، کوئز اور کھیل!
- **Category:** Education (تعلیم)
- **Target Age Group:** 6–8, 9–12, 13–15 (Designed for Families)
- **App Icon:** `play_store_assets/ic_playstore_512.png` (512 × 512 PNG)

### Full Description (Urdu)
**اردو اُستاد** جماعت اول تا ہشتم کے بچوں اور طالب علموں کے لیے ایک خوبصورت، رنگین اور مکمل آف لائن تعلیمی ایپ ہے جو مستند **خطِ نستعلیق** میں اردو پڑھنا، لکھنا اور گرامر سکھاتی ہے۔

✨ **ایپ کی خاص خوبیاں:**
- **مکمل نصاب (جماعت ۱ تا ۸):** حروفِ تہجی، مصوّتے، جوڑ توڑ، واحد جمع، مذکر مؤنث، الفاظ متضاد، مترادف، اسم/فعل/حرف، زمانے، درخواست و مضمون نویسی، علامہ اقبالؔ کی دعا، محاورات، تشبیہ و استعارہ، ردیف و قافیہ اور خلاصہ نویسی۔
- **رنگین اور دلچسپ سرگرمیاں:** استاد جی کے اسباق، ذہانت کا کوئز، جوڑیں ملائیں گیم، جوڑ توڑ (الفاظ بنائیں) اور الٹ پلٹ فلیش کارڈز۔
- **ستارے، تمغے اور پیش رفت:** ہر سبق اور کھیل پر ستارے، پوائنٹس اور انعامی تمغے حاصل کریں۔
- **نستعلیق فونٹ سوئچر:** مہر نستعلیق (نوری انداز) اور نوٹو نستعلیق اردو میں سے انتخاب اور حروف کا سائز کم یا زیادہ کرنے کی سہولت۔
- **مکمل محفوظ اور آف لائن:** کوئی اشتہارات نہیں، کوئی انٹرنیٹ ضروری نہیں اور کوئی ڈیٹا جمع نہیں ہوتا۔

## 2. Google Play Data Safety Form Answers
- Does your app collect or share any required user data types? **No**
- Contains ads? **No**
- Uses location, camera, contacts, microphone? **No**
- Privacy Policy URL: Host `PRIVACY_POLICY.md` (e.g., on GitHub Pages) and paste the HTTPS link.

## 3. Build Signed Release Bundle (`.aab`) for Google Play
```bash
# Step 1: Generate your upload keystore (ONE TIME — keep it safe!)
keytool -genkey -v -keystore ~/urdu-ustad-upload.jks \
  -keyalg RSA -keysize 2048 -validity 10000 -alias upload

# Step 2: Copy template and fill passwords + keystore path
cp android/key.properties.example android/key.properties

# Step 3: Build signed Android App Bundle for Google Play Console
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab

# (Optional) Build direct-install APK for testing on a real phone:
flutter build apk --release
# Output: build/app/outputs/apk/release/app-release.apk
```

## 4. Play Store Compliance Checklist
- [x] `applicationId`: `pk.urduustad.learn`
- [x] `targetSdk = 35`, `compileSdk = 36`, `minSdk = 21`
- [x] R8 code & resource shrinking enabled (`proguard-rules.pro`)
- [x] RTL layout (`android:supportsRtl="true"` + Flutter `TextDirection.rtl`)
- [x] Open-licensed Nastaliq fonts bundled (see `assets/fonts/README_NOORI_FONT.md`)
- [x] Zero dangerous permissions, zero ads, zero cleartext HTTP
- [x] 512×512 Play Store icon ready (`play_store_assets/ic_playstore_512.png`)
- [x] `PRIVACY_POLICY.md` included
- [ ] Replace `support@yourdomain.com` in `PRIVACY_POLICY.md` & host via HTTPS
- [ ] Create Play Console feature graphic (1024×500) and 2–4 device screenshots
