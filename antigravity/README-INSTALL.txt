gemini-proof v1.0 - دليل التثبيت لـ Antigravity و Gemini CLI
إعداد وتطوير: AKRAM-FOUAD
================================================================

الطريقة 1: التثبيت العام التلقائي على كل المشاريع (موصى به)
----------------------------------------------------------------
على Windows (PowerShell):
1. فك ضغط المستودع بالكامل.
2. شغّل سكربت install.ps1 من المجلد الرئيسي (اضغط بالزر الأيمن -> Run with PowerShell):
   powershell -ExecutionPolicy Bypass -File .\install.ps1
3. سيحفظ السكربت نسخة احتياطية من GEMINI.md القديم تلقائياً، ويثبّت GEMINI.md
   ومجلد gemini-proof-references في %USERPROFILE%\.gemini (مثلاً C:\Users\<YourName>\.gemini)
   مع ضبط المسارات المطلقة تلقائياً والتحقق من جميع الملفات السبعة.

على macOS / Linux:
  chmod +x install.sh && ./install.sh

الطريقة 2: التثبيت على مستوى مشروع واحد فقط
----------------------------------------------------------------
انسخ محتويات مجلد antigravity/project/ (ملف AGENTS.md + مجلد references/)
إلى جذر المشروع الذي تريد تفعيل النظام فيه.

بعد التثبيت، افتح جلسة جديدة في Antigravity أو Gemini CLI ليبدأ العمل بالنظام فوراً.
