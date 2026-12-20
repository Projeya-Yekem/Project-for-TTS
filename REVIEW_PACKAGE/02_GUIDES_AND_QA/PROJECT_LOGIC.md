# خريطة منطق مشروع Kurmanji-TTS — Project Logic Map

> أُنشئت في 2026-11-18 من شجرة العمل الحالية في `C:\Users\Luqman\Desktop\Projecton\kurmanji-tts`.
>Stack: Python 3.13 (`.build-venv`) / Flet 0.86.5 / PyInstaller / Piper VITS CLI / sherpa-onnx 2.0.1 / ONNX Runtime.
>Platforms: Windows 11 (سطح المكتب)؛ Linux مدعوم جزئياً عبر `aplay`. لا يوجد هدف جوال بعد.
>نمط الدليل: كل ادعاء ينتهي بدليل `file:line`. الحالات: **مُلاحظ (OBSERVED)** = قرأتُ الكود أو شغّلته، **مُستنتج (INFERRED)** = قراءة عقلانية لكود تم تتبّعه، **غير متحقق (UNVERIFIED)** = مذكور في توثيق أو مُستنتج من وصف وليس مؤكداً بالكود.
>تشغيل التطبيق: شُغّلت الواجهة تفاعلياً في 2026-12-19 وأُخذت 6 لقطات شاشة حقيقية (920×720) في `docs/screenshots/`، وشُغّل `dist/Kurmanji-TTS.exe` وتحقّقنا من توليد WAV في `piper_kmr` و`mms_ara` (OBSERVED).

---

> **تحديث 2026-12-19 (آخر تحديث 2026-12-20 — تصحيح أسماء الطلاب وإعادة البناء والتصدير):** الخريطة كُتبت في 2026-11-18 ثم حُدّثت في 2026-12-19 لتطابق الكود بعد التنظيف، وحُدّثت في 2026-12-20 مع الأطروحة النهائية. المشروع منشور كمصدر مفتوح بموجب رخصة MIT في المستودع العام <https://github.com/Projeya-Yekem/Project-for-TTS>. الحالة الحالية: الاختبارات **35/35** في البيئة الوحيدة `.build-venv` (حُذفت `.venv` الناقصة)، و`settings_version = 5` مع `_migrate_engine_profile_v5`، والصفحة `page.rtl = False` دائماً مع `apply_ui_rtl()` للأقسام العربية، والحوار 920×720، وحجم `dist/Kurmanji-TTS.exe` هو **86,599,436 بايت (82.59 MiB)** ببناء 2026-12-19، و`docs/performance_data.json` يحمل هذه الحالة مع إبقاء قياسات الأداء (RTF/الزمن/الذاكرة) بتاريخ 2026-11-20 كما هي. حُذفت `docs/legacy/` و`docs/archive/` المدمجين، وحُذف الكود الميت `config.model_path_for_voice` و`locales.current_language` و`text_utils.KURMANJI_DIACRITIC_BASES` بعد بحث شامل. أرقام الأسطر أدناه تقريبية.

---

## 0. TL;DR

Kurmanji-TTS هو تطبيق سطح مكتب عربي الواجهة يحوّل نص الكورمانجي (أبجدية Hawar اللاتينية) والعربية الفصحى إلى كلام محلياً على المعالج دون إنترنت. جمهوره طلاب وباحثون يحتاجون صوتاً كورمانجياً دون خدمة سحابية. النشاط الأساسي: كتابة نص → اختيار محرك → توليد WAV → الاستماع داخلياً أو الحفظ.

- **أول ما يراه المستخدم الجديد:** نافذة Flet بعنوان `Kurmanji-TTS` ورسالة `جاري فحص النموذج...` ثم `النموذج جاهز` (`main.py:78`, `locales.py:17-18`).
- **أول قرار عليه اتخاذه:** اختيار `محرك النطق` من ثلاثة خيارات (`locales.py:32-36`, `main.py:279`).
- **أول قيمة حقيقية:** الضغط على `توليد الصوت` فيظهر ملف WAV ومؤشرات `زمن التوليد` و`RTF` (`main.py:44-48`, `main.py:555`).
- **الحلقة التي تُبقي المستخدم:** تكرار تعديل السرعة/المتحدث/النص ثم التوليد والاستماع؛ لا توجد حسابات أو نقاط أو streaks.
- **أكبر تحفظ اليوم:** نماذج Meta MMS مرخّصة `CC-BY-NC 4.0` (غير تجاري فقط). README حُدّث في 2026-12-19 وأصبح يطابق الكود (Flet Desktop، 35 اختباراً، ثلاثة محركات، لا مشغل خارجي).

---

## 1. ما هذا المشروع؟

| | |
| :--- | :--- |
| الغرض | تحويل نص Hawar الكورمانجي والعربية الفصحى إلى كلام WAV على CPU دون شبكة (`main.py:3`, `setup_runtime.py:5`). |
| الجمهور | مستخدم عربي الواجهة يقرأ/يكتب الكورمانجية أو العربية؛ ثلاث لغات واجهة: `ar` و`ku` و`en` (`locales.py:11`). |
| المنصات | Windows أساساً عبر `winmm/MCI`؛ Linux عبر `aplay` (`audio_player.py:152`, `audio_player.py:271`). لا يوجد Android/iOS بعد. |
| المحتوى | نماذج محلية: `model.onnx` (Piper، 90 متحدثاً) + `mms_kmr/model.onnx` + `mms_ara/model.onnx`، وكلها تُجلب مرة واحدة (`config.py:22-24`, `setup_runtime.py:51`). |
| الدخل | لا يوجد (لا إعلانات ولا اشتراك). |
| مؤشر النضج | الإصدار `1.0.0` (`config.py:32`)، 35 اختباراً آلياً (`tests/test_kurmanji_tts.py`، عدد دوال `test_` = 35)، ملف تنفيذي `dist/Kurmanji-TTS.exe` بحجم 86,599,436 بايت (بناء 2026-12-19)، و`performance_data.json` محدّث بهذا الحجم وباختبارات 35/35 مع إبقاء قياسات الأداء بتاريخ 2026-11-20. |

---

## 2. كيف تشغّله؟

| الأمر | ماذا يفعل | ملاحظة |
| :--- | :--- | :--- |
| `.build-venv` (موجودة) أو `py -3.13 -m venv .build-venv` + `pip install -r requirements-build.txt` | يهيّئ البيئة الوحيدة الكاملة (Python 3.13.5) | `requirements-build.txt` يضم Flet وsherpa-onnx 2.0.1 وPyInstaller 6.22.3. حُذفت `.venv` الناقصة في جولة التنظيف. |
| `python setup_runtime.py` | ينزّل Piper و`model.onnx` ونموذجي `mms_kmr`/`mms_ara` وينسخ `models/` إلى `dist/models/` | يتخطّى الملفات الموجودة (`setup_runtime.py:156-181`, `setup_runtime.py:197-205`). |
| `python main.py` | يشغّل واجهة Flet (`main.py:1012-1013`) | يحتاج الملفات السابقة موجودة محلياً. |
| `.build-venv/Scripts/python.exe tests/test_kurmanji_tts.py` | 35 اختبار وحدة/تكامل (35/35 OK بما فيها اختبار MMS الحقيقي) | يستخدم `tests/mock_piper.py`، ويحتاج `.build-venv` لاختبار MMS الحقيقي. |
| `python tests\real_engine_smoke.py` | اختبار Piper الحقيقي + وضعي MMS | يحتاج `.build-venv` لاستيراد sherpa-onnx. |
| `scripts\build_windows.bat` | يبني `dist\Kurmanji-TTS.exe` | يفضّل `.build-venv` إن وُجد ويضيف ملفات sherpa الثنائية (`scripts/build_windows.bat:5-11`, `:26-31`, `:34-36`). |

**البيئة:** لا متغيّرات مطلوبة للمستخدم. سكربت البناء يضبط `SSL_CERT_FILE` من certifi تلقائياً (`scripts/build_windows.bat:20-24`).
**محاكاة تثبيت نظيف:** احذف `%APPDATA%\kurmanji-tts\settings.json` (`config.py:35-44`, `config.py:165`) وأعد تشغيل `main.py`؛ يعود `engine_profile` إلى `piper_kmr` (`config.py:136`, `config.py:159-160`).

---

## 3. كيف يعمل؟

**تسلسل الإقلاع (بداية نظيفة):**

1. `ft.run(main)` يستدعي الدالة `main(page)` — `main.py:1012-1013`.
2. `AppSettings.load()` يقرأ `%APPDATA%\kurmanji-tts\settings.json` أو يعيد الإعدادات الافتراضية — `main.py:80`, `config.py:163-166`.
3. يُحدَّث `model_path` ليطابق `engine_profile` المحفوظ — `main.py:84-92`, `config.py:65-70`.
4. يُنشأ `UnifiedTTSEngine` بثلاثة محركات داخلية — `main.py:101`, `tts_engine.py:713-742`.
5. `page.rtl = False` دائماً (`main.py:928`)، ثم تُبنى البطاقات الأربع (`main.py:941`) و`apply_ui_rtl()` يلفّ الأقسام العربية بـ `rtl=True` (`main.py:971`, `main.py:1027`).
6. `refresh_profile_ui()` ثم `refresh_engine_status()` ثم `page.update()` — `main.py:1007-1009`.

**طبقات النظام:**

| الطبقة | المكان | المسؤولية |
| :--- | :--- | :--- |
| الواجهة | `main.py` | Flet controls، مؤشرات، إعدادات، أحداث (`main.py:227`, `main.py:266`, `main.py:279`). |
| التوجيه | `tts_engine.py` | `UnifiedTTSEngine.set_profile` يختار المحرك (`tts_engine.py:751-759`). |
| المحركات | `tts_engine.py` | `KurmanjiTTSEngine` (Piper) و`SherpaMMSEngine` (MMS) (`tts_engine.py:200`, `tts_engine.py:565`). |
| النص | `text_utils.py` | NFC، أرقام، قاموس، تصفية توكنات (`text_utils.py:68`, `text_utils.py:270`, `text_utils.py:337`). |
| الصوت | `audio_player.py` | MCI/aplay، إدارة ملفات WAV المؤقتة (`audio_player.py:152`, `audio_player.py:396`). |
| الإعدادات | `config.py` | `AppSettings`، مسارات النماذج، `settings_version=5` (`config.py:250-324`). |
| التجهيز | `setup_runtime.py` | تنزيل ومزامنة `dist/models` (`setup_runtime.py:197-205`). |
| الترجمة | `locales.py` | ثلاث لغات واجهة واتجاه RTL (`locales.py:11-12`, `locales.py:15-64`). |

**لماذا لا تتغير الواجهة عند إضافة محرك؟** لأن `EngineStatus` و`SynthesisResult` هما عقد مشترك، و`UnifiedTTSEngine.synthesize` يمرّر الاستدعاء إلى `self.engine.synthesize` بلا أي معرفة بنوع المحرك (`tts_engine.py:48`, `tts_engine.py:62`, `tts_engine.py:779-794`).

---

## 4. العمود الفقري للبيانات والحالة

| المفتاح/المخزن | مَن يكتبه | مَن يقرأه | الشكل | مَن يمسحه |
| :--- | :--- | :--- | :--- | :--- |
| `%APPDATA%\kurmanji-tts\settings.json` | `AppSettings.save` (`config.py:215-220`) | `AppSettings.load` (`config.py:163`) | JSON و13 حقلًا أهمها `engine_profile`, `model_path`, `ui_language` (`config.py:125-137`) | المستخدم يدوياً |
| `models/model.onnx` + `.json` | `setup_runtime.install_kurmanji_model` (`setup_runtime.py:111`) | `KurmanjiTTSEngine.check_status` (`tts_engine.py:248`) | أوزان Piper + ميتاداتا 90 متحدثاً | لا أحد |
| `models/mms_kmr/{model.onnx,tokens.txt}` | `setup_runtime.install_mms_model` (`setup_runtime.py:156`) | `SherpaMMSEngine.check_status` (`tts_engine.py:581`) | ONNX + أبجدية Hawar | لا أحد |
| `models/mms_ara/{model.onnx,tokens.txt,config.json}` | نفسه | نفسه | ONNX + أبجدية عربية | لا أحد |
| `models/pronunciation_dict.json` | `text_utils._load_pronunciation_dict` عند الغياب (`text_utils.py:245`) | `prepare_text_for_tts` (`text_utils.py:270`) | `{"TTS": "tî tî es", ...}` | المستخدم يدوياً |
| `models/speaker_metadata.json` | ثابت في الحزمة | `parse_model_metadata` (`tts_engine.py:73`) | قائمة أسماء متحدثين | لا أحد |
| WAV مؤقت داخل جلسة التشغيل | `AudioSessionManager` (`audio_player.py:80`) | `InAppAudioPlayer` (`audio_player.py:396`) | ملفات PCM 16-bit | `audio_session.shutdown()` (`main.py:996`) |

- **السجل المركزي:** `AppSettings` (13 حقلًا)، لا يوجد كائن مستخدم/تقدّم.
- **السحابة:** لا توجد. كل شيء محلي، والوحيد الذي يلمس الشبكة هو `setup_runtime.py` مرة واحدة فقط عند التجهيز.
- **المزامنة:** `copy_models_to_dist` ينسخ مجلدات `models/` إلى `dist/models/` بعد التنزيل (`setup_runtime.py:181`). لا يوجد conflict handling لأن لا كتابة بعد التثبيت.
- **القواعد الأمنية:** لا توجد قواعد خادم؛ العزل هو عزل عملية Piper عبر `subprocess` فقط (`tts_engine.py:322-345`).

---

## 5. التشغيل الأول: ماذا يرى المستخدم بالترتيب؟

> **مُلاحظ (OBSERVED):** شُغّلت الواجهة تفاعلياً والتُقطت لها 6 لقطات شاشة حقيقية (920×720) في 2026-12-19، مع قراءة الكود أدناه.

| # | اللحظة | ما يظهر | ما يجب أن يفعله المستخدم | الدليل |
| :- | :--- | :--- | :--- | :--- |
| T0 | فتح exe | نافذة 920×720، الوضع الداكن افتراضياً | لا شيء | `main.py` (إعداد النافذة), `config.py:131` |
| T1 | بعد `page.add` | شريط علوي فيه `Kurmanji-TTS` وحالة `جاري فحص النموذج...` وبطاقات: أمثلة، حقل النص، المحرك/المتحدث/السرعة، المشغّل | ينتظر فحص النموذج | `main.py:1000-1009`, `locales.py:16-18` |
| T2 | بعد `refresh_engine_status` | تتغير الحالة إلى `النموذج جاهز (22050 Hz | 90 متحدث)` ويُنشأ `Speaker 54` | يقرأ الحالة | `main.py:532-548`, `locales.py:18` |
| T3 | أول قرار | قائمة `محرك النطق` فيها `Kurmancî — Piper (90)` و`Kurmancî — Meta MMS` و`العربية — Meta MMS` | يختار محركاً | `locales.py:32-36` |
| T4 | بعد الاختيار | يتغير اتجاه الحقل والأمثلة؛ قائمة المتحدثين تُعطَّل مع MMS | يلاحظ التغيير | `main.py:291-317`, `main.py:814-830` |

**البوابة بكلمات بسيطة:** لا توجد شاشة onboarding ولا تسجيل ولا صلاحيات. البوابة الوحيدة هي `engine_profile` في الإعدادات؛ قيمته الافتراضية `piper_kmr` (`config.py:136`). لا يوجد tour ولا coachmarks ولا "تم رؤية من قبل" (`UNVERIFIED` بعد البحث: لم يُعثر على `hasSeen`/`onboarding` في الكود).

---

## 6. الجلسة الأولى: ماذا تفعل خطوة بخطوة؟

1. اكتب أو الصق نصاً في الحقل — يظهر عدّاد `الأحرف:` و`الكلمات:` و`حروف Hawar المكتشفة:` مباشرة (`main.py:227-244`, `locales.py:21-23`).
2. أو اضغط إحدى الرقائق تحت `أمثلة نصية سريعة:` فيُملأ الحقل (`main.py:246-264`, `locales.py:24`).
3. اختر `محرك النطق` — يُكتب `engine_profile` في `settings.json` ويُبدَّل المسار والمتحدث (`main.py:814-830`).
4. اختر `المتحدث` مع Piper فقط — القائمة من `meta.speakers` والافتراضي `Speaker 54` (`main.py:532-548`, `tts_engine.py:146-150`).
5. اضبط `السرعة:` من 0.50x إلى 1.50x — تُحفظ في `settings.json` وتُترجم داخلياً إلى `length_scale = 1/speed` (`config.py:139-142`, `main.py:320-332`).
6. اضغط `توليد الصوت` — يُنشأ WAV، وتظهر `زمن التوليد:` و`مدة الصوت:` و`RTF:` و`التردد:` (`main.py:555-614`, `locales.py:44`, `locales.py:49-53`).
7. اضغط `تشغيل` / `إيقاف مؤقت` / `إيقاف` للاستماع داخل التطبيق، أو `حفظ WAV` للتصدير (`main.py:268-278`).

**اللحظة الفارقة (aha):** ظهور مؤشرات `RTF` ومدة الصوت بعد التوليد مباشرة (`main.py:599-611`).
**إذا بدا التطبيق "مُعدّاً مسبقاً":** احذف `settings.json` من `%APPDATA%\kurmanji-tts` وأعد التشغيل ليعود `piper_kmr`.
**أقصر طريق للقيمة:** رقاقة مثال سريع → `توليد الصوت` → `تشغيل`.

---

## 7. كل الشاشات

هذا التطبيق **لا يملك router**؛ شاشته واحدة تتكوّن من أربع بطاقات. عدد المسارات في router = 0، عدد الصفحات في هذا الجدول = 4 بطاقات + حواران.

| الشاشة/القسم | الملف | الغرض | كيف يصل إليها المستخدم | الحواجز |
| :--- | :--- | :--- | :--- | :--- |
| الشريط العلوي | `main.py:783-804` | الحالة + لغة الواجهة + الإعدادات + الثيم | دائماً ظاهر | لا شيء |
| بطاقة الإدخال | `main.py:919-942` | أمثلة + حقل النص + العدّادات | دائماً ظاهرة | تحقق 5,000 حرف (`text_utils.py:117`) |
| بطاقة التحكم | `main.py:944-963` | محرك النطق + المتحدث + السرعة + التوليد | دائماً ظاهرة | المتحدث معطّل مع MMS (`main.py:305-313`) |
| بطاقة المشغّل | `main.py:965-987` | تشغيل/إيقاف/موضع + مقاييس + حفظ | بعد توليد أول WAV | الأزرار معطّلة قبل Generate (`main.py:268-278`) |
| حوار الإعدادات | `main.py:632-708` | مسارات النموذج وPiper والمثابرة | زر `⚙` (`main.py:711-719`) | لا شيء |
| شريط تنبيه الخطأ | `main.py:117-150` | رسائل مثل `النموذج أو المحرك غير جاهز` | عند فشل | يختفي بعد الإغلاق |

---

## 8. خريطة التنقل

```
نافذة Kurmanji-TTS
├── Header: حالة النموذج | لغة الواجهة | ⚙ الإعدادات | الثيم
├── input_card: أمثلة سريعة → text_input → العدّادات
├── controls_card: محرك النطق → المتحدث → السرعة → توليد الصوت
└── player_card: تشغيل | إيقاف مؤقت | إيقاف | شريط التقدم | المقاييس | حفظ WAV
```

لا توجد مسارات غير قابلة للوصول، ولا عناصر تنقل تؤدي إلى placeholders. لا يوجد BottomNav أو Drawer.

---

## 9. الحلقات

- **حلقة اليوم الأول:** اختيار محرك → كتابة أو اختيار مثال → توليد → استماع → تعديل السرعة/المتحدث → إعادة التوليد (`main.py:555`, `main.py:320`).
- **حلقة يومية:** لا توجد حوافز أو streak؛ المستخدم يعود حين يحتاج صوتاً لنص جديد. لا يوجد تخزين سجل المخرجات بعد إغلاق التطبيق (WAV مؤقت).
- **حلقة طويلة الأمد:** لا توجد مستويات أو unlocks؛ التوسع الوحيد المخطط هو نقل المنطق إلى الجوال (`docs/Kurmanji-TTS_Thesis_Rojava.docx`، القسم 4-11-3 «التوسع في المنصات»).

| الفعل | المكافأة | العتبة/المصدر |
| :--- | :--- | :--- |
| تغيير السرعة | صوت أسرع/أبطأ فوراً | `0.50–1.50` (`config.py:150`) |
| تبديل المحرك | جودة أعلى أو سرعة أعلى | `ENGINE_PROFILES` (`config.py:25`) |
| توليد نص | ملف WAV + RTF | `main.py:599-611` |

**نقطة الانكسار:** إن لم تكن النماذج قد جُمعت محلياً، تظهر `النموذج أو المحرك غير جاهز` وتتوقف الحلقة حتى تشغيل `setup_runtime.py` (`main.py:474`, `locales.py:19`).

---

## 10. الشخصيات والفروع

| الشخصية | الشاشة الأولى | الفرق | الدليل |
| :--- | :--- | :--- | :--- |
| جديد، `piper_kmr` | كما T0–T4 | قائمة 90 متحدثاً، حقل LTR، أمثلة كورمانجية | `config.py:136`, `text_utils.py:22` |
| جديد، `mms_kmr` | نفس الشاشة | متحدث واحد `MMS Speaker 0`، حقل LTR، بلا eSpeak | `locales.py:37`, `main.py:305-313` |
| جديد، `mms_ara` | نفس الشاشة | متحدث `MMS Arabic`، حقل RTL، أمثلة عربية | `locales.py:36`, `locales.py:38`, `main.py:291-296` |
| عائد | يستعيد `engine_profile` و`ui_language` من `settings.json` | لا يعيد الاختيار | `config.py:163-166` |
| بدون إنترنت | يعمل كاملاً بعد التثبيت | لا يوجد مؤشر اتصال في الواجهة | `setup_runtime.py:197-205` |
| واجهة عربية/كوردية/إنجليزية | نفس البطاقات بترجمات مختلفة | `page.rtl` يتغير مع `ar` فقط | `main.py:100`, `locales.py:11-12` |

---

## 11. البوابات والأشياء المخفية

| الشيء | المفتاح/الموضع | الافتراضي | أثر الإيقاف | الدليل |
| :--- | :--- | :--- | :--- | :--- |
| العملية الدافئة | `use_persistent_process` | `True` | يعود إلى استدعاء Piper منفرد أبطأ | `config.py:132`, `tts_engine.py:490-521` |
| وضع MMS | `engine_profile` | `piper_kmr` | يختفي محركا Meta MMS من الاستخدام | `config.py:136` |
| زر التبديل الصوتي | `speaker_dropdown.disabled` | `False` مع Piper | يُعطَّل مع MMS | `main.py:305-313` |
| الإعدادات المتقدمة | حوار `⚙` | مخفي خلف الزر | لا شيء | `main.py:632-719` |
| نموذج Kareem القديم | — | **محذوف** | استُبدل بـ `mms_ara` | `setup_runtime.py:51`, `THIRD-PARTY-LICENSES.md:28-34` |

---

## 12. الحالات الحدّية وسلوك الفشل

- **نص فارغ/رموز فقط:** `validate_editor_text` (`main.py:606`) يختار رسالة مناسبة للمحرك (`validate_empty_kmr` أو `validate_empty_ar`: «يرجى إدخال نص كورمانجي أولاً.» / «يرجى إدخال نص عربي أولاً.»)، ثم `validate_kurmanji_input` (`text_utils.py:134`) يرفض الرموز فقط برسالة `النص يحتوي على رموز فقط`.
- **نص أطول من 5,000 حرف:** رسالة `النص طويل جداً` (`config.py:133`, `locales.py:83`).
- **نموذج مفقود:** `EngineStatus(ready=False)` ورسالة `النموذج أو المحرك غير جاهز` + تلميح `engine_hint` (`main.py:470-474`).
- **sherpa غير مثبت:** `err_sherpa_missing` (`tts_engine.py:595-605`, `locales.py:39`).
- **فشل العملية الدافئة:** يعود تلقائياً إلى one-shot دون إظهار خطأ للمستخدم (`tts_engine.py:497-521`).
- **WAV تالف/صامت:** `verify_wav_file` يرمي `TTSEngineError` (`tts_engine.py:179-197`).
- **إغلاق التطبيق:** يُغلق المشغّل والمحرك ويُنظَّف WAV (`main.py:992-998`).
- **لا يوجد 404** لأن لا مسارات؛ لا يوجد error boundary لأن لا React.

---

## 13. الفجوات التي يعترف بها الكود/التوثيق (محدّث 2026-12-19)

- **تم إصلاح تناقضات README:** حُذف ادعاء الرجوع إلى «مشغل النظام الافتراضي» (الكود يستخدم `aplay` فقط ولا يوجد مشغل خارجي)، وأضيف شرح Flet Desktop مقابل Gradio، والنماذج وتراخيصها، والبيئة الوحيدة `.build-venv`، والمحدوديات.
- **`settings_version` أصبح 5:** أضيف `_migrate_engine_profile_v5` في `config.py` والاختبارات صارت 35.
- **حدود معروفة باقية:**
  - `mms_ara` يحذف الأرقام والتشكيل لأن `models/mms_ara/tokens.txt` لا يحتويها (لا ينطق الأرقام بالعربية).
  - نماذج MMS ثقيلة: نصوص طويلة (~800 حرف) تستهلك 1.5–1.7 GB وقد تستغرق 21–26 ثانية؛ مع حد 5000 حرف ومهلة 60 ثانية قد تصل النصوص الطويلة جداً إلى المهلة.
  - لا تقييم MOS بشري؛ مذكور صراحة كخارج النطاق.
  - لينكس دعم جزئي/تجريبي (`aplay`) وغير مُختبر على جهاز Linux فعلي.
  - `dist/Kurmanji-TTS.exe` الحالي **86,599,436 بايت (82.59 MiB)** ببناء 2026-12-19، و`performance_data.json` حُدّث بهذا الحجم وبعدد الاختبارات 35/35 فقط، بينما أرقام الأداء (RTF/الزمن/الذاكرة) بقيت قياسات 2026-11-20 دون تغيير. الأطروحة أُعيد بناؤها وتصدير PDF في 2026-12-19.
  - حُذف الكود الميت المثبت بعد بحث شامل في الكود والاختبارات والسكربتات: `config.load_speaker_labels` (جولة سابقة)، `config.model_path_for_voice`، `locales.current_language`، `text_utils.KURMANJI_DIACRITIC_BASES`. أُبقي `text_utils.split_long_text` لأن اختباراً يغطيه، و`_AplayBackend` لأن دعم لينكس يعتمد عليه (تجريبي)، و`scripts/build_linux.sh` كسكربت تجريبي. حُذفت `.venv/` و`docs/legacy/` و`docs/archive/` (بعد دمج محتواها) والصور غير المستخدمة في `docs/assets/`.

---

## 14. الدليل والأسئلة المفتوحة

| الادعاء | الحالة | الدليل |
| :--- | :--- | :--- |
| ثلاثة أوضاع محرك موحّدة العقد | OBSERVED | `config.py:25`, `tts_engine.py:713-794` |
| Piper يعمل بعملية دافئة `--json-input` | OBSERVED | `tts_engine.py:306-345`, `tts_engine.py:398` |
| MMS يُبقى في RAM | OBSERVED | `tts_engine.py:581-649` (`self._tts` يُنشأ مرة ويُغلق عند التبديل `tts_engine.py:751-759`) |
| NFC وحروف Hawar | OBSERVED | `text_utils.py:68-76`, `text_utils.py:22` |
| تصفية توكنات MMS | OBSERVED | `text_utils.py:319-359`, `text_utils.py:337` |
| مشغّل MCI/aplay | OBSERVED | `audio_player.py:152`, `audio_player.py:271` |
| 35 اختباراً | OBSERVED | عدّ `def test_` = 35؛ `.build-venv` → `OK` (35/35) |
| الملف التنفيذي يعمل دون إنترنت | OBSERVED (جزئي) | شغّلته وبقي حياً 6s؛ واختبار probe داخل exe نجح بتوليد WAV من `dist/models` |
| ترتيب الشاشة الأول للمستخدم | OBSERVED (2026-12-19) | شُغّلت الواجهة تفاعلياً وأُخذت 6 لقطات شاشة حقيقية في `docs/screenshots/` |
| README يصف الإصدار الحالي | OBSERVED (محدّث 2026-12-19) | `README.md` بعد التحديث |

**UNVERIFIED / أسئلة تحتاج إجابة بشرية:**
- تم رفع `settings_version` إلى 5 وترحيل `tts_language → engine_profile` رسمياً (2026-12-19).
- هل يُسمح بالاستخدام التجاري لنماذج Meta MMS في سياق المشروع؟ الترخيص `CC-BY-NC 4.0` يقول لا (`THIRD-PARTY-LICENSES.md:13`).
- هل سكربت `scripts/build_linux.sh` ما زال متوافقاً مع sherpa-onnx؟ لم يُشغّل في هذه المراجعة.
- أين تُحفظ نية التوسع إلى Android/iOS؟ في التقرير فقط، لا في الكود.

---

## 15. قواعد كتابة الكود وقراءته (للذكاء الاصطناعي القادم)

> هذه قواعد عملية مستنتجة من البنية الحالية، وليست ادعاءات عن سلوك موجود.

1. **لا تضع منطق محرك داخل `main.py`.** أي محرك جديد يُضاف ككلاس في `tts_engine.py` ويُسجَّل في `UnifiedTTSEngine` (`tts_engine.py:713`). الواجهة لا تعرف سوى `check_status()` و`synthesize()`.
2. **لا تغيّر عقد الإرجاع أبداً.** كل محرك يجب أن يُرجع `EngineStatus` و`SynthesisResult` نفس الحقول (`tts_engine.py:48`, `tts_engine.py:62`). هذا هو السبب الذي جعل إضافة MMS بلا إعادة كتابة للواجهة.
3. **سجّل أي نموذج جديد في أربعة أماكن معاً:** ثوابت المسارات في `config.py:22-25`، `ENGINE_PROFILES`، `setup_runtime.MMS_MODELS` (`setup_runtime.py:51`)، وتسميات `locales.py:32-38`. نسيان واحد منها ينتج واجهة بلا محرك أو محرك بلا تنزيل.
4. **الملفات داخل `models/<profile>/` فقط.** نماذج MMS لا تُوضع في جذر `models/` لأن `discover_default_model` يفترض أن `model.onnx` هو نموذج Piper (`config.py:47-56`).
5. **واضح المعنى:** ابدأ كل دالة أو كلاس جديد بـ docstring عربي قصير يشرح *لماذا* يوجد، ثم سطر إنجليزي يشرح *ماذا* يفعل. مثال: `"""يُبقي النموذج في الذاكرة لتجنّب إعادة التحميل. Keeps the ONNX model warm in RAM."""`.
6. **لا أرقام سحرية.** عرّف ثابتاً أعلى الملف لأي قيمة تتكرر (مثل `25 ms` polling أو 5,000 حرف). القيم الموجودة حالياً في `tts_engine.py:398` و`config.py:133` هي المرجع.
7. **أسماء صريحة بوحداتها:** استخدم `length_scale`, `sample_rate`, `generation_time_seconds`, `max_text_length` — لا تختصر إلى `ls` أو `sr` إلا داخل نطاق 3 أسطر.
8. **التحقق من WAV إلزامي.** لا تفترض أن Piper أو sherpa أنتج ملفاً صالحاً؛ مرّر كل مخرج عبر `verify_wav_file` (`tts_engine.py:179`) قبل إرجاع النتيجة.
9. **عزل LTR في النصوص العربية:** في DOCX استخدم LRM/RLM حول الرموز اللاتينية مع NBSP عند الحاجة (كما في مولّد التقرير)، ولا تستخدم FSI/PDI في PPTX لأن PowerPoint يعرضها كربعات؛ استخدم تقسيمRuns حسب النص كما في `deck_lib`. اترك أرقام الأقسام في العناوين غير معزولة حتى يظهر الفراغ بعدها.
10. **الترجمة ليست تجميلاً.** أي نص يراه المستخدم يجب أن يمر عبر `tr(current_lang, key)` (`main.py:82-84`, `locales.py`) ويُضاف بنفس المفتاح إلى اللغات الثلاث؛ اختبار `test_all_languages_have_identical_complete_keys` يفشل إن نسيتَ واحدة (`tests/test_kurmanji_tts.py`).
11. **لا مشغّل خارجي.** لا تضف `os.startfile` أو `xdg-open` أو `flet_audio`؛ المشغّل الداخلي إلزامي (`audio_player.py:396`, اختبار `test_no_external_player_symbols_in_source`).
12. **أي تغيير في `text_utils` أو `tts_engine` يحتاج اختباراً** في `tests/test_kurmanji_tts.py`، ثم شغّل `python tests\test_kurmanji_tts.py` وتأكد أن العدد 35 أو أكثر و`OK`.
13. **التراخيص جزء من الكود.** عند إضافة مكوّن، حدّث `THIRD-PARTY-LICENSES.md` في نفس التغيير، واذكر اسم الترخيص وطريقة العزل (عملية منفصلة أم مكتبة مدمجة).
14. **README ليس مصدر الحقيقة.** إن اختلف مع الكود، صدّق الكود وسجّل الاختلاف في القسم 13 بدل تركه سبباً للارتباك لدى القارئ القادم.
15. **عند بناء exe استخدم `.build-venv`** (البيئة الوحيدة بعد حذف `.venv`) لأنها تضم sherpa-onnx وPyInstaller؛ السكربت يستخدمها تلقائياً (`scripts/build_windows.bat:5-6`).

---

### ملخص للقارئ القادم (4–6 أسطر)

- التطبيق محوّل نص إلى كلام، محلي 100%، بثلاثة أوضاع محرك بواجهة واحدة.
- التشغيل الأول لا يعرض onboarding؛ أول قرار هو اختيار `محرك النطق`.
- هذه الخريطة في `docs\PROJECT_LOGIC.md`؛ الدليل النظري التفصيلي في `docs\Kurmanji-TTS_Thesis_Rojava.docx`، والأدلة العملية في `docs\BEGINNER_GUIDE_AR.md` و`docs\DEFENSE_QA_AR.md`.
- التوثيق حُدّث في 2026-12-19: README والدلائل والأطروحة والعرض تطابق الكود (35/35 اختباراً، `settings_version = 5`، exe 86,599,436 بايت ببناء 2026-12-19، واجهة 920×720)، مع إبقاء أرقام الأداء قياسات 2026-11-20 دون تغيير.
- القاعدة الذهبية: أي محرك جديد يُضاف خلف `UnifiedTTSEngine` ويُرجع نفس الكائنات، ولا يُلمس `main.py` إلا لزر اختيار.
