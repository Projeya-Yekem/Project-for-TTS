# اقرأني أولاً — حزمة مراجعة Kurmanji-TTS

> **التاريخ:** 2026-12-19 (آخر تحديث: 2026-12-20 — اعتماد رخصة MIT والمستودع العام، تصحيح أسماء الطلاب، إعادة بناء الأطروحة والعرض وتصدير PDF)
> **المستودع العام:** <https://github.com/Projeya-Yekem/Project-for-TTS> — الفرع `main` — **رخصة MIT**.
> **هذه الحزمة نسخ فقط (Copies).** الملفات الأصلية باقية في أماكنها داخل المشروع. حذف مجلد `REVIEW_PACKAGE/` لاحقاً آمن تماماً ولا يؤثر على التطبيق أو الأطروحة أو الاختبارات.
> **الحجم الكلي:** 56 ملفاً، ≈8.2 MB (≈7.8 MiB). الحزمة **لا تحتوي** `models/` ولا `piper/` ولا `dist/` ولا `.build-venv/` ولا `.git/` (هذه خارج نطاق الإرسال).

## فهرس المجلد

```text
REVIEW_PACKAGE/
├── 00_READ_ME_FIRST_AR.md          # هذا الملف
├── 01_DOCUMENTS/
│   ├── Kurmanji-TTS_Thesis_Rojava.docx      # الأطروحة (1.20 MB، 492 فقرة، 24 جدولاً، أُعيد بناؤها 2026-12-20)
│   ├── Kurmanji-TTS_Thesis_Rojava.pdf       # PDF مُصدَّر من Word (61 صفحة، 1.55 MB)
│   └── Kurmanji-TTS_Defense_Presentation.pptx  # العرض (634,962 بايت، 14 شريحة محدّثة)
├── 02_GUIDES_AND_QA/
│   ├── README.md                   # دليل المشروع (MIT والمستودع العام)
│   ├── LICENSE                     # رخصة MIT للمشروع
│   ├── BEGINNER_GUIDE_AR.md        # دليل المبتدئين وخطة التعلّم
│   ├── DEFENSE_QA_AR.md            # 20 سؤالاً متوقعاً للمناقشة
│   ├── FOLDER_MAP_AR.md            # خريطة المجلدات والأحجام
│   ├── PROJECT_LOGIC.md            # خريطة منطق المشروع
│   ├── FINAL_REVIEW_REPORT_AR.md   # التقرير النهائي الموحّد
│   └── THIRD-PARTY-LICENSES.md     # التراخيص
├── 03_SCREENSHOTS/
│   ├── 01_main_ar_dark.png ... 06_error_or_empty_check.png  # 6 لقطات حقيقية 920×720
│   └── doc_previews/               # 28 معاينة PNG لصفحات من PDF وPPTX المحدّثين (20 صفحة + 8 شرائح)
└── 04_REPORTS_AND_EVIDENCE/
    ├── CLEANUP_AND_DELETION_LOG_AR.md   # سجل الحذف + ما أُبقي ولماذا + المساحة الموفَّرة
    ├── THESIS_AND_PPTX_CHANGES_AR.md    # كل تعديل قبل → بعد في الأطروحة والعرض والقياسات
    ├── FINAL_REVIEW_REPORT_AR.md        # التقرير النهائي (نسخة)
    ├── DOCX_AUDIT_OUTPUT.txt            # مخرجات scripts/audit_docx.py الفعلية
    ├── TESTS_OUTPUT.txt                 # مخرجات 35/35 الفعلية من .build-venv
    ├── performance_data.json            # قياسات 2026-11-20 + حالة 2026-12-19
    ├── requirements.txt
    ├── requirements-build.txt
    ├── THIRD-PARTY-LICENSES.md
    └── GIT_STATUS_AND_DIFF_STAT.txt     # لقطة حالة Git قبل الـ commit النهائي (التغييرات كلها مثبتة على main)
```

## ملخص ما تغيّر في هذه الجولة

1. **تثبيت رخصة MIT والمستودع العام:** الملفات البرمجية الأساسية الثمانية تحمل `SPDX-License-Identifier: MIT` وحقوق `Kurmanji-TTS Team (University of Rojava)`؛ `LICENSE` يحمل رخصة MIT بأسماء الطلاب الثلاثة (وصُحّح `Sharvan Mahmoud Abdo`)؛ `README.md` و`THIRD-PARTY-LICENSES.md` و`CONTRIBUTING.md` والوثائق وسكربتات الأطروحة محدّثة على MIT/المستودع العام. لا يوجد نص GPL في ملفات التطبيق، وPiper/eSpeak NG يُشغَّلان كعملية خارجية (`subprocess`). اختبار الامتثال صار `TestSyntaxAndMITCompliance` / `test_ast_syntax_and_no_gpl_on_core_files`.
2. **تنظيف آمن:** حُذفت `.venv/` (≈174 MB) و`docs/legacy/` (1.63 MiB) و`docs/archive/` (51 KB) وتقريران قديمان (54 KB) و13 صورة غير مستخدمة في `docs/assets/` (1.00 MiB) و`scripts/_toc_cache.json` (ذاكرة مؤقتة قديمة) — **الموفَّر ≈176.7 MB**. التفاصيل والإثباتات في `CLEANUP_AND_DELETION_LOG_AR.md`.
3. **كود ميت مثبت:** حُذفت `config.model_path_for_voice` و`locales.current_language` و`text_utils.KURMANJI_DIACRITIC_BASES` بعد بحث AST/نصي شامل. أُبقي `split_long_text` (مُختبر) و`_AplayBackend` (لينكس) و`build_linux.sh` (تجريبي).
4. **توثيق موحّد:** `README.md` و`PROJECT_LOGIC.md` و`BEGINNER_GUIDE_AR.md` و`FOLDER_MAP_AR.md` محدّثة، و`DEFENSE_QA_AR.md` جديد (20 سؤالاً)، و`FINAL_REVIEW_REPORT_AR.md` تقرير موحّد بديل القديمين.
5. **الأطروحة:** أُعيد بناؤها (1.20 MB؛ 1,195,170 بايت، 492 فقرة، 24 جدولاً، 61 صفحة PDF) لتشمل 35/35، `settings_version = 5`، الوحدات الثماني، تاريخ القياس 2026-11-20، حجم الـ exe 86,599,436 بايت (82.59 MiB) بتاريخ 2026-12-19، اللقطات الست الجديدة، محدوديات `mms_ara` وحد 5000 حرف/60 ثانية، ومراجع eSpeak NG وPhoonnx (2024a/2024b) في ترتيبها الأبجدي، مع استبدال رابط المستودع القديم برابط المستودع العام بموجب MIT. فهرسا الجداول والأشكال كلٌّ في صفحة واحدة بعد إصلاح `TOC 1`. وفي ضربة الإصلاح النهائي أُصلحت وحدة MiB والشكل 4-1 وقسم 3-13 وملاحظات BiDi، وأُزيلت الصفحات الفارغة/اليتيمة. التدقيق: **`OK: Zero OOXML or bidi issues found.`**
6. **PDF:** صُدِّر فعلياً من Word في 2026-12-20 (1.55 MB؛ 1,545,213 بايت، 61 صفحة) بعد تصحيح أسماء الطلاب واعتماد MIT — لا ملف قديم متبقٍ.
7. **العرض التقديمي:** 14 شريحة (634,962 بايت، 6 ملفات وسائط بعد التنظيف)؛ حُدّثت الأرقام (35/35، 82.59 MiB، 119.85 MB، 73.65/108.73/108.74 MiB) والنصوص والرسوم (بالشكل 4-1 المحدّث) ولقطة الواجهة وملاحظات الشرائح، وحُوّلت الشريحة 13 وملاحظاتها من صياغة «مملوك/مغلق» إلى صياغة MIT/مفتوح المصدر.
8. **الاختبارات:** `.build-venv` → **35/35 OK** (بما فيها MMS الحقيقي وفحوص AST/MIT/غياب GPL/المشغل الخارجي). المخرجات في `TESTS_OUTPUT.txt`. كما نجحت الحزمة (35 اختباراً مع تخطّي اختبار MMS وحده) بلا اعتماديات خارجية عبر `python -m unittest discover -s tests -v` كما في سير عمل GitHub Actions.
9. **أسماء الطلاب (تصحيح 2026-12-20):** `لقمان آلا حسين (ZKB-042) · شرفان محمود عبدو (ZKB-035) · أمينة فسيح حسين (ZKB-010)` وبالإنجليزية: `Luqman Ala Hussein · Sharvan Mahmoud Abdo · Amina Faseeh Hussein` — في `scripts/thesis_front.py` و`scripts/thesis_back.py` والشريحة 1 من العرض، وصفر بقايا للأسماء القديمة في DOCX/PDF/PPTX.

## الأرقام المرجعية (ثابتة في كل الملفات)

- **35/35 اختباراً** (2026-12-19، وأُعيد التحقق 2026-12-20 في `.build-venv` الوحيدة).
- **`dist/Kurmanji-TTS.exe` = 86,599,436 بايت = 82.59 MiB** (بناء 2026-12-19).
- **`settings_version = 5`** (ترحيل v1→v5).
- **920×720** نافذة التطبيق، و**`Kurmancî — Piper (90)`** تسمية المحرك الأساسي.
- **أرقام الأداء RTF/الزمن/الذاكرة (2026-11-20) لم تتغير:** RTF 0.06–0.30، ذاكرة 119.85–1,708.22 MB، وزمن MMS الطويل 21.37s / 26.09s.

## ملاحظات صريحة لما لم يُختبر

- لم يُجرَ تقييم MOS بشري، ولم يُختبر تشغيل على Linux فعلي (`aplay` تجريبي)، ولم يُعَد اختبار جهاز نظيف بلا إنترنت.
- لم تُعَد تجربة أزرار التشغيل/الإيقاف/حفظ WAV تفاعلياً في هذه الجولة؛ الـ exe بُني وشُغّل في جولة التلميع وأُثبت توليد WAV في `piper_kmr` و`mms_ara`.
- في شريحة 8 من العرض تظهر الأرقام المختلطة بترتيب LTR طبيعي (`20-11-2026`)؛ النص مفهوم وهو موروث من القالب.
- **Git:** التغييرات مثبتة ومدفوعة إلى المستودع العام على الفرع `main` بواسطة حساب `kban19`؛ `GIT_STATUS_AND_DIFF_STAT.txt` لقطة قبل الـ commit النهائي.

## كيف تتحقق سريعاً بنفسك؟

```bash
# من جذر المشروع:
.build-venv/Scripts/python.exe tests/test_kurmanji_tts.py           # المتوقع: Ran 35 tests ... OK
.build-venv/Scripts/python.exe scripts/audit_docx.py docs/Kurmanji-TTS_Thesis_Rojava.docx  # المتوقع: Zero OOXML or bidi issues
ls -la dist/Kurmanji-TTS.exe                                        # المتوقع: 86,599,436 بايت
```
