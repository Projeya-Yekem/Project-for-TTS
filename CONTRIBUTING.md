# دليل المساهمة وسير العمل الجماعي — Kurmanji-TTS

- **الترخيص:** المشروع منشور بموجب رخصة MIT (ملف `LICENSE`)؛ أي مساهمة تُقدَّم تحت الرخصة نفسها.
- **الفرع الرئيسي (`main`):** فرع الإصدارات المستقر. تُفضَّل التعديلات عبر فرع مستقل ثم Pull Request بعد نجاح فحص GitHub Actions (`Unit Tests` على Windows وUbuntu). لا توجد حالياً حماية مفعّلة على الفرع في إعدادات GitHub، لذلك يلتزم المشرفون بعدم الدفع المباشر إلى `main` إلا بعد تشغيل الاختبارات محلياً.
- **الفروع:** يعمل كل عضو على فرع ميزة مستقل (مثل `feat/ui-polish` أو `fix/tts-chunking`) ثم يفتح Pull Request.
- **شروط الدمج:** مراجعة عضو واحد على الأقل + نجاح فحص GitHub Actions (`Unit Tests` على Windows وUbuntu، ويتضمن `compileall` و`unittest discover`).
- **تعديل الكود والاختبارات:** أي تعديل في `text_utils.py` أو `tts_engine.py` أو `audio_player.py` يجب أن يرافقه اختبار وحدة في `tests/test_kurmanji_tts.py`.
- **تعديل الأطروحة:** لا تعدّل `docs/Kurmanji-TTS_Thesis_Rojava.docx` يدوياً؛ عدّل `scripts/thesis_*.py` ثم شغّل `python scripts/build_thesis.py` و`python scripts/audit_docx.py`، ويمكن تحديث حقول Word وتصدير PDF عبر `scripts/finalize_thesis_pdf.ps1` على Windows.
- **البيئة الكاملة:** استخدم `.build-venv` مع `pip install -r requirements-build.txt` لتشغيل الاختبارات الـ35 كاملة بما فيها اختبار MMS الحقيقي.
