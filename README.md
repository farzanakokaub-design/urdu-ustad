# اردو اُستاد (Urdu Ustad)

<p align="center">
  <img src="play_store_assets/ic_playstore_512.png" width="128" alt="Urdu Ustad Icon" />
</p>

An offline-first, colorful, kid-friendly **Flutter Android app** that teaches Urdu from **Class 1 to Class 8 (جماعت اول تا ہشتم)** in authentic **Nastaliq calligraphy**. Built with Google Play Store & Families Policy best practices.

## 📱 Download APK on Android
**[⬇️ Download UrduUstad-v1.0.apk (19.1 MB)](https://github.com/farzanakokaub-design/urdu-ustad/raw/main/apk/UrduUstad-v1.0.apk)** *(built for `arm64-v8a`, works on most modern Android phones).*

1. Tap **`UrduUstad-v1.0.apk`** on your Android phone to download.
2. Open the downloaded file from your **Files** app or **Chrome Downloads**.
3. If prompted, allow **Install unknown apps** for your browser/file manager.
4. Tap **Install** and launch **اردو اُستاد**!

## ✨ Key Features
- **Complete Class 1–8 Curriculum:**
  - **Class 1:** حروفِ تہجی، شرارتی حروف، مصوّتے، ۲ و ۳ حرفی الفاظ، رنگ/پھل، ننھی حمد
  - **Class 2:** جوڑ توڑ، واحد جمع، مذکر مؤنث، اردو گنتی (۱–۱۰)، کہانی: سچ کا انعام
  - **Class 3:** جملہ سازی، اسم، الفاظ متضاد، پاکستان کے چار موسم
  - **Class 4:** اسم، فعل، حرف، تین زمانے، مترادف الفاظ، اتحاد میں برکت، درخواست نویسی
  - **Class 5:** اسمِ معرفہ و نکرہ، محاورات، علامہ اقبالؔ کی نظم: *لب پہ آتی ہے دعا*
  - **Class 6:** صفت و موصوف، سابقے و لاحقے، مضمون نویسی (*محنت کی عظمت*)
  - **Class 7:** فاعل/مفعول/فعل، مرکبِ اضافی، تشبیہ، مکالمہ نویسی (*شجرکاری*)
  - **Class 8:** اصنافِ ادب (حمد، نعت، غزل، افسانہ)، ردیف و قافیہ، استعارہ، ضرب الامثال، خلاصہ نویسی
- **Colorful Interactive Activities:** Teacher Lesson Reader, Multiple-Choice Quizzes, Match-the-Pairs Game (**جوڑیں ملائیں**), Word Builder (**الفاظ بنائیں / جوڑ توڑ**), and Flip Flashcards (**فلیش کارڈز**).
- **Play-Store-Safe Nastaliq Typography:** Built-in font switcher between **Mehr Nastaliq Web** (Lahori Nastaliq, CC BY-SA 4.0) and **Noto Nastaliq Urdu** (Google Fonts, SIL OFL 1.1), plus an optional drop-in slot for **Jameel Noori Nastaleeq** (see [`assets/fonts/README_NOORI_FONT.md`](assets/fonts/README_NOORI_FONT.md)).
- **100% Offline & Child-Safe:** Zero ads, zero tracking, zero dangerous permissions, local progress persistence via `SharedPreferences`.

## 🛠️ Local Development & Play Store Release
```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --release --target-platform android-arm64
```
For Play Store signing (`.aab`), listing copy, and Data Safety answers, see [`PLAY_STORE_LISTING.md`](PLAY_STORE_LISTING.md) and [`PRIVACY_POLICY.md`](PRIVACY_POLICY.md).
