# دليل المبتدئين لمشروع Kurmanji-TTS

> هذا الدليل مكتوب لطلاب مبتدئين في البرمجة يريدون فهم كل جزء من المشروع بأنفسهم قبل المناقشة.
> طريقة القراءة: كل مرة ترى فيها `ملف.py:رقم` فهذا يعني «افتح الملف وانظر إلى السطر المذكور».
> أرقام الأسطر تقريبية وقد تتغير قليلاً إذا أضفت تعليقات لاحقاً.
> آخر تحديث: 2026-12-19 (جولة المراجعة الشاملة والتنظيف).

**فكرة المشروع في سطر واحد:** المستخدم يكتب نصاً كورمانجياً (أو عربياً فصحى كإضافة مساندة) في نافذة سطح مكتب، فيضغط زراً واحداً فيسمع صوتاً مولَّداً محلياً على المعالج — بدون إنترنت ولا متصفح ولا خادم.

---

## 1. الملفات الثمانية الأساسية (جدول سهل)

| # | الملف | دوره بجملة واحدة | تشبيه من الحياة اليومية | مثال ملموس (افتح عليه) |
| :-- | :--- | :--- | :--- | :--- |
| 1 | `main.py` | «المدير»: يبني النافذة، يربط الأزرار بالأحداث، وينسّق بين كل الأجزاء. | مدير مطعم: يستقبل الطلب، يرسله للمطبخ، ثم يقدّم الطبق للزبون. | `handle_generate` في `main.py:639`: عندما تضغط «توليد الصوت» تبدأ هذه الدالة الخطوات بالترتيب. |
| 2 | `ui_components.py` | «الديكور»: يصنع عناصر الواجهة (شريط علوي، حقل نص، أزرار، بطاقة المشغل) ولا يعرف شيئاً عن المحركات. | عامل تجهيز الطاولات: يرتب الكراسي والصحون قبل وصول الزبون. | `build_editor` في `ui_components.py:206` يبني مربع النص، و`ltr` في `ui_components.py:32` يعزل الأرقام والكلمات اللاتينية. |
| 3 | `text_utils.py` | «مدقق اللغة»: ينظّف النص، يطبّع Unicode، يحوّل الأرقام الكورمانجية إلى كلمات، ويجهّز النص للمحرك. | مترجم/محرر يراجع النص ويصلح الأخطاء المطبعية قبل إعطائه للقارئ. | `normalize_kurmanji_text` في `text_utils.py:89` و`prepare_text_for_tts` في `text_utils.py:337`. |
| 4 | `tts_engine.py` | «المطبخ»: يحتوي المحركات الثلاثة (`Piper` و`MMS`) خلف عقد واحد، ويتأكد أن ملف الصوت الناتج سليم. | مطبخ فيه ثلاثة طهاة مختلفون، وكلهم يقدّمون الطبق بنفس الشكل. | `KurmanjiTTSEngine` في `tts_engine.py:378` (Piper)، و`SherpaMMSEngine` في `tts_engine.py:699` (MMS)، و`verify_wav_file` في `tts_engine.py:158`. |
| 5 | `audio_player.py` | «جهاز الاستماع»: يدير ملفات WAV المؤقتة ويشغّل الصوت داخل التطبيق (ويندوز عبر MCI، لينكس عبر `aplay`). | سمّاعة داخل الغرفة: لا نستدعي سمّاعات خارجية ولا نفتح نوافذ مشغّلات أخرى. | `AudioSessionManager` في `audio_player.py:96` و`InAppAudioPlayer` في `audio_player.py:437`. |
| 6 | `config.py` | «دفتر العناوين والإعدادات»: ثوابت التطبيق، مسارات النماذج، قراءة/حفظ `settings.json`، وترحيل الإعدادات القديمة. | دفتر ملاحظات المدير: أين الملفات؟ وما تفضيلات المستخدم؟ وكيف نرقّي الدفتر القديم؟ | `AppSettings` في `config.py:218`، `settings_version = 5` في `config.py:233`، و`migrate_settings` في `config.py:192`. |
| 7 | `locales.py` | «قاموس اللغات»: ترجمات الواجهة بالعربية والكورمانجية والإنجليزية + اتجاه RTL وعزل BiDi. | لوحة إرشادات متعددة اللغات على أبواب المبنى. | `tr` في `locales.py:359` و`is_rtl` في `locales.py:354` و`msg` في `locales.py:385`. |
| 8 | `setup_runtime.py` | «عامل التجهيز الأولي»: ينزّل Piper والنماذج الثلاثة مرة واحدة مع إنترنت ثم ينسخها لـ `dist`. | موظف التوصيل: يجلب الأجهزة والمكوّنات مرة واحدة، وبعدها يعمل كل شيء محلياً. | `install_piper` في `setup_runtime.py:128` و`install_mms_model` في `setup_runtime.py:199`. |

> **ملفات مساعدة مهمة:** `tests/test_kurmanji_tts.py` (35 اختباراً تحرس السلوك والترخيص)، `tests/mock_piper.py` (محاكي Piper للاختبارات)، `tests/real_engine_smoke.py` (قياس المحركات الحقيقية)، `requirements.txt` (اعتماديات التشغيل)، `requirements-build.txt` (sherpa-onnx + PyInstaller لبيئة البناء `.build-venv`).

---

## 2. رحلة النص: من لوحة المفاتيح إلى مكبر الصوت

تخيّل أنك كتبت: **«Çiya, êvar, îro, şev, ûr, xanî û welat di zimanê kurdî de pir girîng in»** وضغطت «توليد الصوت». هذا ما يحدث بالترتيب:

```text
لوحة المفاتيح
   │  (حدث on_change)
   ▼
main.py  on_text_changed (260) ──► عدّادات الأحرف والكلمات وحروف Hawar
   │
   │  المستخدم يضغط «توليد الصوت»
   ▼
main.py  handle_generate (614)
   ├─► validate_editor_text (590)
   │      └─► text_utils.py  validate_kurmanji_input (135)
   │             └─► normalize_kurmanji_text (90)  +  unicodedata.normalize("NFC") (104)
   ├─► main.py  build_tts_text (155)
   │      ├─ piper_kmr / mms_kmr ─► text_utils.py prepare_text_for_tts (338)   [Piper]
   │      │                          أو prepare_text_for_mms (403)            [MMS]
   │      └─ mms_ara             ─► prepare_text_for_mms(نص, "ar") (403)
   ├─► main.py  run_synthesis (546)  ──► asyncio.to_thread (556)  [خيط خلفي، الواجهة لا تتجمد]
   │      └─► tts_engine.py  UnifiedTTSEngine.synthesize (928)
   │             ├─ Piper ─► KurmanjiTTSEngine.synthesize (636)
   │             │            ├─ الوضع الدافئ _synthesize_warm (517) إن كان مفعّلاً
   │             │            └─ وإلا الوضع الفردي _synthesize_oneshot (550)
   │             └─ MMS   ─► SherpaMMSEngine.synthesize (818)
   │                          └─ يحوّل العينات العشرية إلى WAV 16-bit عبر _write_pcm_wav (793)
   │      └─► tts_engine.py  _finish_result (133) ─► verify_wav_file (158)
   │             (يتأكد أن الملف غير فارغ وغير صامت ويحسب التردد والمدة)
   ├─► main.py  load_synthesis_result (578)
   │      ├─► audio_player.py  AudioSessionManager.register_generated_wav (119)
   │      ├─► audio_player.py  InAppAudioPlayer.load (437)
   │      ├─► main.py  show_metrics (567)  [زمن التوليد، المدة، RTF، التردد، المتحدث]
   │      └─► main.py  update_player_buttons (354)
   │
   │  المستخدم يضغط «تشغيل»
   ▼
main.py  handle_play (443)
   ├─► audio_player.py  المشغل الداخلي: _MciBackend (173) على ويندوز أو _AplayBackend (298) على لينكس
   └─► main.py  progress_loop (398): كل 100 ms يسأل «أين وصل الصوت؟» ويحرّك شريط التقدم
```

**أين تظهر رسالة الخطأ؟** إذا كان النص فارغاً أو رموزاً فقط أو أطول من 5000 حرف، يتوقف المسار عند `validate_editor_text` (`main.py:606`) وتظهر رسالة حمراء عبر `show_error` (`main.py:242`). مثال حقيقي محفوظ في `docs/screenshots/06_error_or_empty_check.png`.

**ماذا يحدث عند إغلاق التطبيق؟** `on_disconnect` (`main.py:877`) يستدعي إغلاق المشغل وتنظيف الملفات المؤقتة وإغلاق المحركات.

---

## 3. المصطلحات ببساطة (كأنك تشرحها لشخص لم يبرمج أبداً)

| المصطلح | بكلمات بسيطة | أين تراه في مشروعنا؟ |
| :--- | :--- | :--- |
| **Hawar** | الأبجدية اللاتينية المستخدمة لكتابة الكورمانجية (فيها حروف خاصة مثل `ç ê î ş û`). | `KURMANJI_SPECIAL_CHARS` في `text_utils.py` (قسم 1، يبدأ عند 28). |
| **NFC** | طريقة قياسية لتوحيد شكل الحروف في Unicode؛ مثلاً حرف `ê` قد يُكتب بحرف واحد أو بحرف `e` + علامة فوقه، فيوحّدهما NFC إلى شكل واحد. | `unicodedata.normalize("NFC", ...)` في `text_utils.py:103`. |
| **VITS** | نوع من الشبكات العصبية يحوّل النص إلى صوت مباشرة (نموذج «من نص إلى موجة صوت»). | اسمه في وصف النماذج: Piper VITS و`OfflineTtsVitsModelConfig` في `tts_engine.py:729`. |
| **ONNX** | صيغة ملف موحّدة لتشغيل النماذج المدرَّبة على أجهزة مختلفة. ملف `.onnx` هو «عقل» النموذج. | `models/model.onnx` لـ Piper و`models/mms_kmr/model.onnx` و`models/mms_ara/model.onnx`. |
| **Piper** | برنامج تحويل نص إلى كلام يعمل كملف تنفيذي خارجي. نرسل له النص فيعيد ملف WAV. | `piper/windows/piper.exe` ويستخدمه `KurmanjiTTSEngine` في `tts_engine.py:378`. |
| **sherpa-onnx** | مكتبة بايثون تشغّل نماذج ONNX داخل نفس برنامج بايثون (بدون تشغيل برنامج منفصل). | `import sherpa_onnx` داخل `_load_sherpa_tts` في `tts_engine.py:721`؛ تحتاج بيئة `.build-venv`. |
| **RTF** (Real-Time Factor) | نسبة زمن التوليد إلى مدة الصوت. RTF = 0.26 تعني أن توليد صوت مدته 4 ثوانٍ استغرق حوالي ثانية واحدة (أسرع من الزمن الحقيقي). | يُحسب في `tts_engine.py` (`_finish_result` عند 133) ويُعرض في `show_metrics` (`main.py:583`). |
| **Sample Rate** (معدل العينات) | عدد القياسات الصوتية في الثانية. 22050 Hz تعني 22050 قياساً في كل ثانية (Piper)، و16000 Hz لنماذج MMS. | يظهر في شريط الحالة وصف المقاييس «التردد». |
| **Warm Process** (العملية الدافئة) | نُبقي برنامج Piper مفتوحاً في الخلفية بعد أول تشغيل، فلا نعيد تحميل النموذج في كل مرة. | `_start_persistent_process` في `tts_engine.py:475` و`_synthesize_warm` في `tts_engine.py:517`. |
| **RTL / BiDi** | RTL = الكتابة من اليمين إلى اليسار (العربية). BiDi = خلط اتجاهين في السطر؛ نستخدم حروف عزل `\u2066 ... \u2069` لكي لا ينقلب ترتيب الأرقام والكلمات اللاتينية داخل النص العربي. | `is_rtl` في `locales.py:354`، و`ltr` و`mixed_text_row` في `ui_components.py:32` و`:37`. |
| **PyInstaller** | أداة تحزم كود بايثون والمكتبات في ملف تنفيذي `.exe` يعمل بدون تثبيت بايثون على جهاز المستخدم. | `scripts/build_windows.bat` و`requirements-build.txt` والملف الناتج `dist/Kurmanji-TTS.exe`. |

### كلمات أخرى ستقابلها في الكود

- **`subprocess`**: تشغيل برنامج خارجي (مثل `piper.exe`) من داخل بايثون. لا نستورد كود Piper داخل مشروعنا بل نكلّمه كنافذة سوداء مستقلة.
- **`asyncio.to_thread`**: ينقل العمل الثقيل (التوليد) إلى خيط خلفي كي لا تتجمد النافذة. تلاقيه في `main.py:562`.
- **`RLock`**: قفل يسمح لخيط واحد فقط باستخدام المحرك في اللحظة نفسها، ويمنع أن يفسد توليدان متزامنان النتيجة. تلاقيه في `tts_engine.py:395` و`:716` وفي المشغل `audio_player.py` (داخل `InAppAudioPlayer`).
- **`MCI`**: واجهة وسائط قديمة ومدمجة في ويندوز تشغّل WAV مباشرة من داخل البرنامج. يغلفها `_MciBackend` في `audio_player.py:173`.
- **`aplay`**: أداة لينكس صغيرة لتشغيل الصوت؛ نرسل لها الصوت الخام عبر الأنابيب. يغلفها `_AplayBackend` في `audio_player.py:298`.
- **`settings.json`**: ملف إعدادات المستخدم في `%APPDATA%\kurmanji-tts\` على ويندوز. يحتوي 13 حقلاً منها `engine_profile` و`ui_language` و`settings_version`.
- **`\u2066` و`\u2069`**: رمز «ابدأ العزل من اليسار» LRI ورمز «انهِ العزل» PDI. تجد شرحهما بالعربية في `locales.py:31-34` و`ui_components.py:25-29`.

---

## 4. خريطة تعلّم عملية (2–3 أسابيع)

> القاعدة: اقرأ القسم المذكور في الكود + شرحه في هذا الدليل، ثم اشرحه بصوتك لزميلك في دقيقتين. إذا لم تستطع الشرح، أعد القراءة.
> كل جلسة 45–60 دقيقة. الجدول مقترح: 5 جلسات في الأسبوع لمدة أسبوعين، وأسبوع ثالث للمراجعة والأسئلة.

### الأسبوع الأول — فهم الهيكل ورحلة النص

| الجلسة | اقرأ في الكود | ماذا تفهم؟ | سؤال تحقق |
| :--- | :--- | :--- | :--- |
| 1 | `README.md` (الأقسام 1–3) ثم `main.py:88-153` | ثوابت التطبيق، حالة الشاشة `Screen`، لماذا نحفظ كل العناصر في كائن واحد. | ما الفرق بين «الحالة» في `Screen` و«الثوابت» في أعلى الملف؟ |
| 2 | `ui_components.py:23-66` ثم `:201-238` | كيف يُبنى الشريط العلوي وحقل النص، ولماذا نعزل الأرقام بـ `ltr()`. | لماذا نضع `\u2066` حول `RTF` في واجهة عربية؟ |
| 3 | `main.py:242-332` | `show_error`، `on_text_changed`، `refresh_profile_ui`؛ كيف تتغير الواجهة عند تبديل المحرك. | ماذا يحدث للمتحدث في `mms_ara`؟ (ابحث في `pin_single_speaker` عند 333) |
| 4 | `text_utils.py:27-157` | قائمة حروف Hawar، NFC، `analyze_text`، `validate_kurmanji_input`. | لماذا نحتاج NFC قبل إرسال النص للمحرك؟ |
| 5 | `text_utils.py:158-191` ثم `:240-369` | `split_long_text`، تحويل الأرقام إلى كلمات، القاموس، الاختصارات، `prepare_text_for_tts`. | ما الفرق بين `prepare_text_for_tts` و`prepare_text_for_mms`؟ |

### الأسبوع الثاني — المحركات والصوت والواجهة

| الجلسة | اقرأ في الكود | ماذا تفهم؟ | سؤال تحقق |
| :--- | :--- | :--- | :--- |
| 6 | `tts_engine.py:55-203` | أنواع البيانات (`SynthesisResult`, `EngineStatus`)، و`verify_wav_file`. | لماذا نرفض ملف WAV صامتاً؟ |
| 7 | `tts_engine.py:378-593` | `KurmanjiTTSEngine`: الفحص، الأمر، `RLock`، الوضع الدافئ ثم الفردي. | ما الفائدة من إبقاء Piper مفتوحاً؟ وماذا يحدث إذا فشل؟ |
| 8 | `tts_engine.py:699-852` ثم `:856-951` | `SherpaMMSEngine` و`UnifiedTTSEngine` (الراوتر). | كيف تختار الواجهة المحرك الصحيح دون أن تعرف تفاصيله؟ |
| 9 | `audio_player.py:38-167` ثم `:169-292` | إدارة الملفات المؤقتة، `inspect_wav`، مشغل ويندوز MCI. | متى تُحذف ملفات WAV المؤقتة؟ |
| 10 | `audio_player.py:293-497` ثم `main.py:365-546` | مشغل لينكس `aplay`، الواجهة الموحدة `InAppAudioPlayer`، دورة التشغيل والتقدم. | لماذا لا نستخدم `os.startfile` لفتح الصوت؟ |

### الأسبوع الثالث — التوليد والإعدادات والترخيص والمراجعة

| الجلسة | اقرأ في الكود | ماذا تفهم؟ | سؤال تحقق |
| :--- | :--- | :--- | :--- |
| 11 | `main.py:562-671` | `handle_generate` من أولها لآخرها، ولماذا نستخدم `asyncio.to_thread`. | ماذا سيحدث لو نفّذنا `synthesize` مباشرة في الخيط الرئيسي؟ |
| 12 | `main.py:672-880` | الثيم، حوار الإعدادات، تبديل المحرك واللغة، `on_disconnect`. | لماذا نحفظ الإعدادات عند التغيير؟ |
| 13 | `config.py:150-292` | سلسلة الترحيل v1→v5، `AppSettings.load/save`.

 | ماذا يحدث لملف إعدادات قديم نسخته 2 فيه `length_scale`؟ |
| 14 | `locales.py:19-64` و`:343-384` + `tests/test_kurmanji_tts.py` (اختبارات الترجمة والاتجاه) | كيف نضمن أن اللغات الثلاث متطابقة المفاتيح؟ | أي اختبار يفشل لو أضفت مفتاحاً للعربية فقط؟ |
| 15 | `setup_runtime.py:34-255` + `docs/FINAL_REVIEW_REPORT_AR.md` | التنزيل الأولي، الترخيص، والمحدوديات. | ما ترخيص نموذجي MMS؟ وهل يصلحان للاستخدام التجاري؟ |

### تمرين بسيط وآمن (بدون تعديل أي ملف في المشروع)

سنختبر `text_utils.py` من الطرفية فقط. لا نكتب أي ملف ولا نغيّر الكود. افتح الطرفية في مجلد المشروع وشغّل:

**في Git Bash على جهاز المشروع:**

```bash
.build-venv/Scripts/python.exe - <<'PY'
# 1) تطبيع NFC: حرف ê مكتوب بطريقتين مختلفتين في Unicode
from text_utils import normalize_kurmanji_text, analyze_text, kurmanji_number_to_words
from text_utils import prepare_text_for_tts, prepare_text_for_mms, split_long_text

a = "e\u0302"          # e + علامة المدة (شكل غير مطبّع)
b = "\u00ea"           # ê كحرف واحد
print("قبل:", len(a), "بعد NFC:", len(normalize_kurmanji_text(a)), "هل تساوى الشكلان؟", normalize_kurmanji_text(a) == normalize_kurmanji_text(b))

# 2) تحليل النص: كم حرفاً؟ كم كلمة؟ وما حروف Hawar المكتشفة؟
info = analyze_text("Çiya, êvar, îro, şev, ûr, xanî û welat di zimanê kurdî de pir girîng in")
print("الأحرف:", info.char_count, "| الكلمات:", info.word_count, "| Hawar:", info.special_chars_found)

# 3) تحويل الأرقام إلى كلمات كورمانجية
print(kurmanji_number_to_words(2026))

# 4) تجهيز النص لـ Piper (أرقام + اختصارات)
print(prepare_text_for_tts("Sala 2026, 50% û PDF."))

# 5) تجهيز النص لـ MMS: الكورمانجية تلفظ الأرقام، والعربية تحذف الأرقام والتشكيل
print(prepare_text_for_mms("Çiya (2026)! Tu çawa yî?", "kmr"))
print(repr(prepare_text_for_mms("مَرْحَباً (2026) بالعربية.", "ar")))

# 6) تقسيم النص الطويل إلى جمل
print(split_long_text("Çiya xweş e. Ez ji te hez dikim! Tu çawa yî?", max_chunk_chars=25))
PY
```

**النتائج التي يفترض أن تراها (مأخوذة من تشغيل حقيقي على هذا الجهاز):**
- السطر 1: `NFC: 2 1 True` — النص الأصلي طوله حرفان (e + علامة)، وبعد NFC أصبح حرفاً واحداً، والشكلان متساويان.
- الأحرف: `71` | الكلمات: `15` | Hawar: `('Ç', 'ê', 'î', 'ş', 'û', 'x', 'w')`.
- `kurmanji_number_to_words(2026)` → `du hezar û bîst û şeş`.
- `prepare_text_for_tts("Sala 2026, 50% û PDF.")` → `Sala du hezar û bîst û şeş, ji sedî pêncî û pî dî ef.`.
- `prepare_text_for_mms("Çiya (2026)! Tu çawa yî?", "kmr")` → `çiya du hezar û bîst û şeş tu çawa yî` (حروف صغيرة، الأرقام صارت كلمات، وعلامات التعجب والأقواس حُذفت).
- `prepare_text_for_mms("مَرْحَباً (2026) بالعربية.", "ar")` → `'مرحبا  بالعربية'`: لاحظ أن الأرقام `2026` والتشكيل (الفتحة) والأقواس والنقطة اختفت، وبقيت الحروف العربية فقط. هذه هي المحدودية المعروفة: `mms_ara` لا ينطق الأرقام حالياً لأن `models/mms_ara/tokens.txt` لا يحتوي أرقاماً ولا تشكيلاً.
- `split_long_text("Çiya xweş e. Ez ji te hez dikim! Tu çawa yî?", max_chunk_chars=25)` → `['Çiya xweş e.', 'Ez ji te hez dikim!', 'Tu çawa yî?']`.

> إن أردت تجربة تعديل الكود لاحقاً: عدّل شيئاً صغيراً، ثم شغّل الاختبارات فوراً:
> `.build-venv/Scripts/python.exe tests/test_kurmanji_tts.py` (يجب أن تنجح 35/35).
> لا تلمس ترويسة حقوق التأليف ورخصة MIT (`Copyright ...` و`SPDX-License-Identifier: MIT`) ولا تضف أي مشغل خارجي (`os.startfile` / `xdg-open` / `flet_audio`) ولا أي نص GPL.

---

## 5. أسئلة المناقشة

انتقلت الأسئلة المتوقعة كلها إلى ملف واحد موحّد: **`docs/DEFENSE_QA_AR.md`** (20 سؤالاً بإجابات قصيرة وصادقة، ويشمل خلاصة الأسئلة القديمة في `CODE_WALKTHROUGH` و`DEFENSE_CHEATSHEET` اللذين حُذفا بعد الدمج).

قبل المناقشة احفظ من هذا الدليل: جدول الملفات الثمانية (القسم 1)، ورحلة النص (القسم 2)، وثلاثة مصطلحات: Hawar/NFC، RTF، Warm Process (القسم 3).

**أهم 5 أرقام يجب أن تكون على طرف لسانك:** 35/35 اختباراً (2026-12-19) · `Kurmanji-TTS.exe` = 86,599,436 بايت (82.59 MiB، بناء 2026-12-19) · `settings_version = 5` · نافذة 920×720 · بيئة واحدة `.build-venv`.

> أرقام الأداء (RTF 0.06–0.30 والذاكرة 119.85–1,708.22 MB) تبقى قياسات **2026-11-20** كما في `docs/smoke_results_2026-11-20.txt`.

---

## 6. قواعد ذهبية قبل أي تعديل

1. اقرأ الملف أولاً، ثم عدّل أصغر شيء ممكن.
2. لا تحذف `asyncio.to_thread` ولا `RLock` ولا `verify_wav_file` ولا الوضع الدافئ في Piper.
3. لا تلمس ترويسة حقوق التأليف ورخصة MIT (`Copyright (c) 2026 Kurmanji-TTS Team (University of Rojava)` و`SPDX-License-Identifier: MIT`) في أعلى الملفات الثمانية.
4. لا تضف `os.startfile` أو `xdg-open` أو `flet_audio`، ولا أي نص GPL.
5. أي نص يراه المستخدم يجب أن يُضاف للمفاتيح الثلاثة معاً في `locales.py` (العربية والكورمانجية والإنجليزية).
6. بعد أي تعديل: `.build-venv/Scripts/python.exe tests/test_kurmanji_tts.py` وتأكد أن النتيجة `OK` (35/35). لا توجد بيئة `.venv` ثانية؛ `.build-venv` هي البيئة الوحيدة.
7. لا تعدّل أرقام الأداء في `docs/performance_data.json` (RTF/الزمن/الذاكرة، قياس 2026-11-20) ولا في الأطروحة إلا من قياس فعلي جديد موثق؛ التحديثات الإدارية المسموحة موثقة في `docs/FINAL_REVIEW_REPORT_AR.md`.
