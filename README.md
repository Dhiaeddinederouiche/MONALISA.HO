<<<<<<< HEAD
# 🌟 MONALISA.HO - منصة التواصل الاجتماعي

> **منصة شبكة اجتماعية شاملة ومتقدمة مع مميزات عصرية**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Node.js](https://img.shields.io/badge/Node.js-18+-green.svg)](https://nodejs.org/)
[![SQLite](https://img.shields.io/badge/Database-SQLite-blue.svg)](https://www.sqlite.org/)

## ✨ المميزات الرئيسية

### 🔐 الأمان والمصادقة
- **تسجيل دخول آمن عبر Google OAuth 2.0**
- **JWT tokens** للمصادقة الآمنة
- **حماية متقدمة** مع rate limiting و CORS

### 🎨 التصميم والتجربة
- **واجهة مستخدم عصرية** بأسلوب Material Design
- **🌙 وضع مظلم/فاتح** قابل للتبديل
- **📱 تصميم متجاوب** لجميع الأجهزة
- **دعم اللغة العربية** مع اتجاه RTL

### 🚀 المميزات الاجتماعية
- **📱 القصص المؤقتة (Stories)** - 24 ساعة
- **💬 الرسائل الخاصة** بين الأصدقاء
- **🔔 الإشعارات الفورية** للتفاعلات
- **👥 إدارة الأصدقاء** وطلبات الصداقة
- **📷 رفع الصور والفيديوهات**
- **🔍 البحث في المستخدمين**
- **❤️ الإعجاب والتعليقات**

### ⚡ الأداء والتكنولوجيا
- **تحديثات فورية** باستخدام Socket.io
- **PWA** للعمل دون اتصال
- **قاعدة بيانات SQLite** محسّنة
- **ضغط الملفات** وتحسين الأداء

## 🛠️ التثبيت والتشغيل

### الطريقة السريعة (Windows)
```bash
# انقر مرتين على ملف setup.bat
setup.bat
```

### الطريقة اليدوية
```bash
# 1. تحميل المشروع
git clone https://github.com/DRmonalisa/MONALISA.HO.git
cd MONALISA.HO

# 2. تثبيت المتطلبات
npm install

# 3. إعداد متغيرات البيئة
cp .env.example .env
# عدل ملف .env وأضف Google Client ID

# 4. تشغيل الخادم
npm start
```

### 🌐 فتح التطبيق
```
http://localhost:3000
```

## ⚙️ إعداد Google OAuth

1. **اذهب إلى [Google Cloud Console](https://console.cloud.google.com/)**
2. **أنشئ مشروع جديد** أو اختر مشروع موجود
3. **فعل Google+ API**
4. **أنشئ OAuth 2.0 Client ID** (Web application)
5. **أضف الروابط المسموحة:**
   - `http://localhost:3000` (للتطوير)
   - `https://yourdomain.com` (للإنتاج)

6. **انسخ Client ID** وأضفه في ملف `.env`:
```env
GOOGLE_CLIENT_ID=your_google_client_id_here.apps.googleusercontent.com
```

## 📱 المميزات التفاعلية

### 📸 إنشاء منشور
- اكتب محتوى المنشور
- اختر خصوصية (عام/أصدقاء/خاص)
- أرفع صورة أو فيديو
- شارك مع أصدقائك

### 📱 القصص (Stories)
- أنشئ قصة نصية أو صورة
- تنتهي تلقائياً بعد 24 ساعة
- شاهد قصص الأصدقاء
- تفاعل مع الإعجابات

### 💬 الرسائل
- ابحث عن الأصدقاء
- أرسل رسائل خاصة
- إشعارات فورية
- دعم النصوص والصور

### 👥 إدارة الأصدقاء
- ابحث عن مستخدمين جدد
- أرسل طلبات صداقة
- اقبل أو ارفض الطلبات
- شاهد قائمة أصدقائك

## 📁 هيكل المشروع

```
MONALISA.HO/
├── 📄 server.js              # الخادم الرئيسي
├── 📄 index.html             # الصفحة الرئيسية
├── 📄 sw.js                  # Service Worker
├── 📄 manifest.json          # PWA Manifest
├── 📄 package.json           # متطلبات npm
├── 📄 .env.example           # متغيرات البيئة
├── 📄 setup.bat              # ملف التثبيت السريع
├── 📄 README.md              # هذا الملف
├── 📁 uploads/               # الملفات المرفوعة
└── 📁 node_modules/          # المتطلبات
```

## 🔧 API Endpoints

### المصادقة
- `POST /api/auth/google` - تسجيل دخول Google
- `POST /api/auth/logout` - تسجيل خروج

### المستخدمين
- `GET /api/user/:id` - معلومات المستخدم
- `PUT /api/user/:id` - تحديث الملف الشخصي
- `GET /api/users/search` - البحث في المستخدمين

### المنشورات
- `GET /api/feed` - الخلاصة الرئيسية
- `POST /api/posts` - إنشاء منشور
- `GET /api/posts/:id` - تفاصيل منشور
- `PUT /api/posts/:id` - تحديث منشور
- `DELETE /api/posts/:id` - حذف منشور

### التفاعلات
- `POST /api/likes` - إعجاب
- `POST /api/comments` - تعليق
- `GET /api/posts/:id/comments` - تعليقات المنشور

### الأصدقاء
- `POST /api/friends/request` - طلب صداقة
- `PUT /api/friends/:id` - قبول/رفض طلب
- `GET /api/friends` - قائمة الأصدقاء

### القصص
- `GET /api/stories` - القصص النشطة
- `POST /api/stories` - إنشاء قصة
- `POST /api/stories/:id/view` - مشاهدة قصة

### الرسائل
- `GET /api/messages/:userId` - محادثة
- `POST /api/messages` - إرسال رسالة

### الإشعارات
- `GET /api/notifications` - الإشعارات
- `PUT /api/notifications/:id/read` - تحديد كمقروء

## 🚀 النشر والاستضافة

### Heroku (مجاني)
```bash
heroku create monalisa-ho
git push heroku main
```

### Railway (مجاني)
```bash
railway login
railway link
railway up
```

### VPS (مثل DigitalOcean)
```bash
# تثبيت Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# رفع المشروع
git clone https://github.com/DRmonalisa/MONALISA.HO.git
cd MONALISA.HO
npm install
npm start
```

## 🔒 الأمان

- **تشفير كامل** للبيانات الحساسة
- **حماية CSRF** للنماذج
- **تحقق صحة البيانات** على الخادم
- **معدلة طلبات** لمنع الهجمات
- **تسجيل آمن** للأحداث الأمنية

## 📊 الإحصائيات والأداء

- **📱 PWA**: يعمل دون اتصال بالإنترنت
- **⚡ Socket.io**: تحديثات فورية
- **🗄️ SQLite**: قاعدة بيانات خفيفة وسريعة
- **🔍 Indexes**: تحسين سرعة الاستعلامات
- **📊 Real-time**: تتبع المستخدمين المتصلين

## 🤝 المساهمة

نرحب بالمساهمات! يرجى:

1. Fork المشروع
2. إنشاء branch جديد (`git checkout -b feature/AmazingFeature`)
3. Commit التغييرات (`git commit -m 'Add some AmazingFeature'`)
4. Push للـ branch (`git push origin feature/AmazingFeature`)
5. فتح Pull Request

## 📄 الترخيص

هذا المشروع مرخص تحت رخصة MIT - راجع ملف [LICENSE](LICENSE) للتفاصيل.

## 🆘 الدعم والمساعدة

### استكشاف الأخطاء
```bash
# تشغيل مع logs مفصلة
DEBUG=* npm start

# فحص قاعدة البيانات
sqlite3 social.db .tables
```

### المشاكل الشائعة
- **Google OAuth لا يعمل**: تأكد من Client ID في `.env`
- **الصور لا تظهر**: تأكد من مجلد `uploads`
- **Socket.io لا يتصل**: تحقق من المنفذ 3000

## 🎯 خطة التطوير المستقبلي

- [ ] **📹 البث المباشر** و الفيديوهات
- [ ] **👥 المجموعات** والصفحات
- [ ] **🎮 الألعاب** والترفيه
- [ ] **📊 التحليلات** والإحصائيات
- [ ] **🤖 الذكاء الاصطناعي** للمحتوى
- [ ] **🌐 دعم اللغات** المتعددة
- [ ] **📱 تطبيق جوال** أصلي

---

## 📞 تواصل معنا

- **GitHub Issues**: [الإبلاغ عن مشاكل](https://github.com/DRmonalisa/MONALISA.HO/issues)
- **Discussions**: [المناقشات](https://github.com/DRmonalisa/MONALISA.HO/discussions)

---

**🚀 استمتع بالتواصل الاجتماعي مع MONALISA.HO!**

*منصة التواصل الاجتماعي المثالية للعرب* 🇸🇦🇪🇬🇦🇪🇰🇼🇯🇴🇱🇧🇲🇦🇹🇳🇶🇦🇴🇲🇧🇭🇮🇶
=======
# MONALISA.HO
>>>>>>> 57f4886813a521445a9377371a9fad94c9ee8526
