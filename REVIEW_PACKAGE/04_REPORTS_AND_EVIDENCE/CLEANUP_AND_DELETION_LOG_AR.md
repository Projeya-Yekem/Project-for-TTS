# سجل التنظيف والحذف — Kurmanji-TTS

> التاريخ: 2026-12-19 (آخر تحديث للحزمة: 2026-12-20)
> النطاق: جذر المشروع `C:\Users\Luqman\Desktop\Projecton\kurmanji-tts`، مع تنظيف إضافي عند الدمج في المستودع العام `Projeya-Yekem/Project-for-TTS`.
> القاعدة: لم يُحذف أي عنصر أساسي، ولم يُحذف أي شيء قبل إثبات عدم استخدامه. جميع أحجام البايتات مأخوذة من `stat` قبل الحذف.

## 1. جدول ما حُذف

| # | المسار المحذوف | الحجم | سبب الحذف | إثبات أنه غير مستخدم |
| :-- | :--- | ---: | :--- | :--- |
| 1 | `.venv/` | ≈174 MB (`du -sm` = 174) | بيئة افتراضية ناقصة (MSYS2 Python 3.12.11 بلا `sherpa-onnx`) تسبب لبساً مع البيئة الكاملة. | بعد تحديث `scripts/build_windows.bat` ليستخدم `.build-venv` فقط وإزالة `.venv` من `scripts/build_linux.sh` (مع إبقاء `.venv` كبديل اختياري إن أُنشئ)، لا يوجد سكربت أو اختبار يستدعي `.venv`. كل الاختبارات تعمل في `.build-venv`: 35/35. |
| 2 | `docs/legacy/Kurmanji-TTS_Graduation_Report.docx` | 886,527 بايت | تقرير تخرج قديم (نسخة سابقة) مكرر مع الأطروحة الحالية. | بحث في `scripts/*.py` والكود والاختبارات: لا مرجع لـ `docs/legacy`. |
| 3 | `docs/legacy/Kurmanji-TTS_Graduation_Report.pdf` | 825,126 بايت | نفس السبب. | نفس البحث. |
| 4 | `docs/legacy/report_build_stats.json` | 126 بايت | إحصاءات بناء التقرير القديم. | نفس البحث. |
| 5 | `docs/archive/CODE_WALKTHROUGH_AR.md` | 44,235 بايت | شرح قديم بأرقام أقدم (34 اختباراً)؛ دُمجت خلاصته المفيدة في `docs/DEFENSE_QA_AR.md` و`docs/BEGINNER_GUIDE_AR.md`. | لا سكربت يشير إلى `docs/archive`؛ أُعيدت صياغة الأسئلة المهمة (المسار، الملفات، `get_app_root`، `length_scale`، الترحيل، الخصوصية، RAM) في `DEFENSE_QA_AR.md`. |
| 6 | `docs/archive/DEFENSE_CHEATSHEET_AR.md` | 8,193 بايت | بطاقة مناقشة قديمة؛ دُمج كل ما فيها من أسئلة ورقم في `docs/DEFENSE_QA_AR.md`. | نفس البحث. |
| 7 | `docs/UPDATED_PROJECT_REPORT_AR.md` | 40,057 بايت | تقرير تحديث سابق؛ دُمجت معلوماته الصحيحة في `docs/FINAL_REVIEW_REPORT_AR.md`. | لا سكربت يشير إليه. |
| 8 | `docs/FINAL_POLISH_REPORT_AR.md` | 15,220 بايت | تقرير تلميع سابق؛ دُمج في `docs/FINAL_REVIEW_REPORT_AR.md`. | لا سكربت يشير إليه. |
| 9 | `docs/assets/architecture.png` | 235,325 بايت | صورة قديمة غير مستخدمة. | فحص `scripts/*.py`: السكربتات تستخدم `architecture_hybrid.png` و`pipeline_hybrid.png` و`vits_flow.png` و`assets/thesis/*` فقط. |
| 10 | `docs/assets/chart_dashboard.png` | 104,197 بايت | رسم قديم غير مستخدم. | نفس الفحص. |
| 11 | `docs/assets/chart_hybrid_audio.png` | 59,169 بايت | رسم قديم غير مستخدم (مضمّن سابقاً داخل PPTX؛ استُبدل). | نفس الفحص. |
| 12 | `docs/assets/chart_hybrid_gen.png` | 70,983 بايت | رسم قديم غير مستخدم (مضمّن سابقاً داخل PPTX؛ استُبدل). | نفس الفحص. |
| 13 | `docs/assets/chart_hybrid_rtf.png` | 69,135 بايت | رسم قديم غير مستخدم (مضمّن سابقاً داخل PPTX؛ استُبدل). | نفس الفحص. |
| 14 | `docs/assets/chart_hybrid_tests.png` | 68,785 بايت | رسم قديم غير مستخدم. | نفس الفحص. |
| 15 | `docs/assets/chart_performance.png` | 98,238 بايت | رسم قديم غير مستخدم. | نفس الفحص. |
| 16 | `docs/assets/chart_resources.png` | 89,127 بايت | رسم قديم غير مستخدم. | نفس الفحص. |
| 17 | `docs/assets/logo_lockup_dark.png` | 34,403 بايت | شعار قديم غير مستخدم في سكربتات البناء (شعار العرض مضمّن داخل ملف PPTX). | نفس الفحص. |
| 18 | `docs/assets/logo_lockup_light.png` | 34,522 بايت | نفس السبب. | نفس الفحص. |
| 19 | `docs/assets/logo_mark.png` | 11,914 بايت | نفس السبب. | نفس الفحص. |
| 20 | `docs/assets/pipeline.png` | 97,185 بايت | صورة قديمة؛ المستخدمة هي `pipeline_hybrid.png`. | نفس الفحص. |
| 21 | `docs/assets/ui_mockup.png` | 76,330 بايت | لقطة واجهة قديمة؛ استُبدلت داخل PPTX باللقطة الحقيقية `docs/screenshots/01_main_ar_dark.png`. | نفس الفحص. |
| 22 | `scripts/_toc_cache.json` | 7,818 بايت | ذاكرة مؤقتة قديمة غير مستخدمة في أي سكربت، تحمل فهرس محتويات وأرقام اختبارات قديمة (34/37). | بحث في `scripts/*.py`: لا مرجع للملف؛ حُذف من المستودع عند الدمج. |
| 23 | ملفات مؤقتة لهذه الجولة | — | `_deadcode_audit.py`، `_update_docs.py`، `_update_pptx.py`، `_export_pdf.py`، `_render_previews.py`، `_pptx_preview_export.pdf`، `REVIEW_PACKAGE/_audit_tmp.txt`، و`__pycache__/` (الجذر و`scripts/` و`tests/`). | أُنشئت للتنفيذ فقط وحُذفت بعد الانتهاء. |

### ملخص المساحة

| البند | الحجم |
| :--- | ---: |
| `.venv/` | ≈174 MB |
| `docs/legacy/` (3 ملفات) | 1,711,779 بايت = 1.63 MiB |
| `docs/archive/` (ملفان) | 52,428 بايت = 51 KB |
| تقريرا التحديث والتلميع | 55,277 بايت = 54 KB |
| 13 صورة في `docs/assets/` | 1,049,313 بايت = 1.00 MiB |
| **الإجمالي الموفَّر** | **≈176.7 MB** |

### تعديلات كود مصاحبة للحذف (لم تُحذف ملفاتها)

- `scripts/build_windows.bat`: أُزيل الاعتماد على `.venv` وأصبح يطلب `.build-venv` فقط مع رسالة واضحة.
- `scripts/build_linux.sh`: صار يفضّل `.build-venv` (مع إبقاء `.venv` بديلاً إن أُنشئت) ويثبّت `requirements-build.txt` بدل `pyinstaller` وحده.

## 2. جدول ما أُبقي رغم أنه قد يبدو زائداً — ولماذا

| العنصر المُبقى | الحجم/السبب الظاهري | سبب الإبقاء الحقيقي |
| :--- | :--- | :--- |
| `config.model_path_for_profile` | دالة مسارات | مستخدمة في التطبيق والاختبارات؛ لم تُلمس. |
| `text_utils.split_long_text` | لا تستدعيها الواجهة حالياً | مغطّاة باختبار `test_long_text_sentence_splitting`؛ حذفها يكسر الاختبار. |
| `audio_player._AplayBackend` | غير مُختبر على لينكس فعلياً | خلفية تشغيل لينكس التجريبية؛ حذفها يلغي الدعم الجزئي الموثق. |
| `scripts/build_linux.sh` | سكربت تجريبي غير مُختبر | مذكور في التوثيق كدعم لينكس تجريبي؛ أُبقي وحُدّث مسار البيئة فقط. |
| `tests/mock_piper.py` و`tests/real_engine_smoke.py` | جزء من `tests/` | دليل الجودة والقياس للجنة التخرج. |
| `docs/performance_data.json` و`docs/smoke_results_2026-11-20.txt` | ملفات قياس | مصدر أرقام الفصل الرابع القابلة للتحقق؛ لم تُمس قيم الأداء فيها. |
| `docs/assets/architecture_hybrid.png`، `pipeline_hybrid.png`، `vits_flow.png` | صور | تستخدمها `scripts/build_thesis.py` و`thesis_*.py`. |
| `docs/assets/thesis/fig_4_1..3.png` + `Rojava_University_Logo_for_Thesis.jpg` | صور تُولَّد/تُستخدم في كل بناء | `build_thesis.py` يعيد توليد الرسوم الثلاثة، والشعار مستخدم في الغلاف والغلاف الخلفي. |
| `docs/assets/thesis/` | مجلد | ضروري للأطروحة. |
| `docs/performance_data.json` | حُدّث | التحديث إداري فقط (35/35 وحجم exe 86,599,436) مع إبقاء قياسات 2026-11-20. |
| `.freebuff/` | 151 بايت | ملف `project-id` و`.gitignore` لأداة التطوير؛ ليس مخلفات ولا يخص التطبيق. |
| `.build-venv/` | 472 MB | البيئة الوحيدة الكاملة (Flet + sherpa-onnx + PyInstaller)؛ الاختبارات والبناء يعتمدان عليها. |
| `dist/` | 412 MB | النسخة الجاهزة للتوزيع؛ تحتوي الـ exe الحالي 86,599,436 بايت + النماذج + Piper. |
| `models/` | 292 MB | أوزان النماذج الثلاثة؛ بدونها لا يعمل التطبيق. |
| `piper/` | 38 MB | محرك Piper التنفيذي؛ بدونه لا يعمل `piper_kmr`. |
| `tests/` | <1 MB | اختبارات الجودة الـ35 (بما فيها AST والملكية وغياب GPL والمشغل الخارجي). |
| `docs/screenshots/` | 376 KB | 6 لقطات حقيقية جديدة 920×720؛ الأطروحة والعرض والحزمة تستخدمها. |
| `REVIEW_PACKAGE/` | ≈8.2 MB (56 ملفاً، ≈7.8 MiB) | نسخ فقط للإرسال (تشمل الآن `LICENSE` والأطروحة والعرض النهائيين)؛ حذف المجلد لاحقاً آمن تماماً ولا يؤثر على المشروع. |

## 3. تدقيق الكود الميت — تفاصيل إضافية

- حُذف `config.model_path_for_voice` (6 أسطر): لا استدعاء في الكود أو الاختبارات أو السكربتات.
- حُذف `locales.current_language` (3 أسطر): لا استدعاء؛ المتغير الداخلي `_current_language` بقي مستخدماً في `msg` و`set_current_language`.
- حُذف `text_utils.KURMANJI_DIACRITIC_BASES` (سطر واحد): ثابت غير مستخدم.
- حُذف سابقاً `config.load_speaker_labels` (جولة التلميع) وبقي `tts_engine._load_speaker_display_labels` الفعّال.
- لا استيرادات غير مستخدمة في الملفات الثمانية. (`from __future__ import annotations` ليس استيراداً ميتاً.)
- لم تُحذف أي دالة/ثابت عليه اختبار أو مستدعى من السكربتات.

## 4. ما لم يُحذف من الجذر رغم كونه قابلاً لإعادة التوليد

- `dist/` و`.build-venv/`: يمكن إعادة بنائهما، لكنهما ضروريان الآن للتسليم والاختبارات؛ أُبقيا.
- `build/` و`Kurmanji-TTS.spec`: غير موجودين أصلاً (نُظِّفا في جولة سابقة).
- `tests/real_output/`: غير موجود؛ مُستبعد في `.gitignore`.
