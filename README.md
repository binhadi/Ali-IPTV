# Ali IPTV — Official Releases (النسخة الكاملة والمحمولة)

مشغّل IPTV ثنائي اللغة (العربية RTL / الإنجليزية LTR) يدعم **M3U / M3U8**، **Xtream Codes**، و**Stalker / Ministra** مع مدمج `FFmpeg`، دليل القنوات (EPG)، الشاشات المتعددة، قائمة القنوات الشفافة بملء الشاشة، الرقابة الأبوية (قفل وإخفاء القوائم والأقسام برقم سري)، والتحديث المرحلي لقوائم التشغيل الكبيرة.

> جميع الإصدارات المنشورة هنا **نظيفة بالكامل** بدون أي اشتراكات مسبقة وبدون كود المصدر.

---

## التحميل المباشر (Windows x64)
من صفحة الإصدارات: [GitHub Releases — Ali IPTV](https://github.com/binhadi/Ali-IPTV/releases/latest)

- **نسخة التثبيت الكاملة (Setup Installer)**: `Ali IPTV 1.0.1 Setup.exe`
- **النسخة المحمولة النظيفة (Portable Single-EXE)**: `Ali IPTV 1.0.1 Portable Clean.exe`

---

## التحديث المباشر من داخل البرنامج
- التطبيق مضبوط افتراضياً على هذا المستودع (`binhadi/Ali-IPTV`).
- من داخل **Ali IPTV ← الإعدادات ← التحديث المباشر عبر GitHub**، يمكنك التحقق من التحديثات وتثبيتها مباشرة بنقرة واحدة للنسخة المثبتة والمحمولة.

---

## لنشر إصدار جديد لاحقاً
1. انسخ ملفَي الإصدار الجديد (`Setup.exe` و`Portable Clean.exe`) إلى هذا المجلد وحدّث رقم `version` في `version.json`.
2. نفّذ:
   ```powershell
   .\publish-release.ps1 -Repo "binhadi/Ali-IPTV"
   ```
