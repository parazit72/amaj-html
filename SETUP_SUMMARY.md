# خلاصه راه‌اندازی داکر / Docker Setup Summary

## ✅ نصب کامل شد / Installation Complete

داکر با موفقیت روی سرور شما نصب و پیکربندی شده است.

Docker has been successfully installed and configured on your server.

---

## 📦 نسخه‌های نصب شده / Installed Versions

| Component | Version |
|-----------|---------|
| Docker Engine | 29.1.3 |
| Docker Compose | 5.0.0 |
| containerd | 2.2.0 |
| runc | 1.3.4 |

---

## 🚀 راه‌اندازی سریع / Quick Start

### شروع دیمون داکر / Start Docker Daemon

```bash
# استفاده از اسکریپت راه‌اندازی
# Use the startup script
./start-docker.sh

# یا به صورت دستی
# Or manually
sudo dockerd --iptables=false --storage-driver=vfs > /tmp/dockerd.log 2>&1 &
```

### تست نصب / Test Installation

```bash
# اجرای کانتینر تستی
# Run test container
sudo docker run --rm hello-world

# بررسی وضعیت داکر
# Check Docker status
sudo docker info
```

---

## 📁 فایل‌های ایجاد شده / Created Files

### 1. **Dockerfile**
فایل تعریف ایمیج داکر برای برنامه Node.js

Docker image definition for Node.js application

### 2. **docker-compose.yml**
تعریف سرویس‌های چندگانه شامل:
- وب اپلیکیشن (Web Application)
- پایگاه داده PostgreSQL (PostgreSQL Database)
- کش Redis (Redis Cache)
- پروکسی Nginx (Nginx Proxy)

Multi-service definition including web app, database, cache, and proxy

### 3. **.dockerignore**
فایل‌های نادیده گرفته شده در ساخت ایمیج

Files to exclude from Docker build

### 4. **nginx.conf**
پیکربندی Nginx به عنوان reverse proxy

Nginx configuration as reverse proxy

### 5. **start-docker.sh**
اسکریپت خودکار راه‌اندازی داکر

Automated Docker startup script

### 6. **package.json** و **index.js**
نمونه برنامه Node.js/Express

Example Node.js/Express application

### 7. **README_DOCKER.md**
راهنمای کامل و دستورات پرکاربرد

Complete guide with common commands

---

## 🔧 دستورات اصلی / Essential Commands

### مدیریت کانتینرها / Container Management

```bash
# لیست کانتینرهای در حال اجرا
# List running containers
sudo docker ps

# اجرای کانتینر جدید
# Run new container
sudo docker run -d --name my-app -p 8080:80 nginx:latest

# متوقف کردن کانتینر
# Stop container
sudo docker stop my-app

# حذف کانتینر
# Remove container
sudo docker rm my-app

# مشاهده لاگ‌ها
# View logs
sudo docker logs -f my-app
```

### مدیریت ایمیج‌ها / Image Management

```bash
# لیست ایمیج‌ها
# List images
sudo docker images

# دانلود ایمیج
# Pull image
sudo docker pull ubuntu:latest

# ساخت ایمیج
# Build image
sudo docker build -t my-app:latest .

# حذف ایمیج
# Remove image
sudo docker rmi my-app:latest
```

### داکر کامپوز / Docker Compose

```bash
# راه‌اندازی تمام سرویس‌ها
# Start all services
sudo docker compose up -d

# متوقف کردن تمام سرویس‌ها
# Stop all services
sudo docker compose down

# بازسازی و راه‌اندازی مجدد
# Rebuild and restart
sudo docker compose up -d --build

# مشاهده لاگ‌ها
# View logs
sudo docker compose logs -f
```

---

## 🔒 امنیت / Security Notes

- ✅ کاربر فعلی به گروه `docker` اضافه شده است
  Current user added to `docker` group

- ⚠️ برای داده‌های حساس از متغیرهای محیطی استفاده کنید
  Use environment variables for sensitive data

- ⚠️ فایل `.env` را به `.gitignore` اضافه کنید
  Add `.env` to `.gitignore`

---

## 🎯 مثال کاربردی / Practical Example

### ساخت و اجرای برنامه نمونه / Build and Run Example App

```bash
# 1. ساخت ایمیج
# Build image
sudo docker build -t my-node-app:latest .

# 2. اجرای کانتینر
# Run container
sudo docker run -d -p 3000:3000 --name node-app my-node-app:latest

# 3. تست برنامه
# Test application
curl http://localhost:3000

# 4. مشاهده لاگ‌ها
# View logs
sudo docker logs -f node-app
```

### استفاده از Docker Compose

```bash
# 1. راه‌اندازی تمام سرویس‌ها
# Start all services
sudo docker compose up -d

# 2. بررسی وضعیت
# Check status
sudo docker compose ps

# 3. اتصال به دیتابیس
# Connect to database
sudo docker exec -it my-postgres-db psql -U admin -d myapp_db

# 4. متوقف کردن
# Stop services
sudo docker compose down
```

---

## 🛠️ عیب‌یابی / Troubleshooting

### مشکل: داکر اجرا نمی‌شود
**Problem: Docker not starting**

```bash
# بررسی لاگ‌ها
# Check logs
cat /tmp/dockerd.log

# راه‌اندازی مجدد
# Restart
sudo pkill -f dockerd
./start-docker.sh
```

### مشکل: خطای دسترسی
**Problem: Permission denied**

```bash
# استفاده از sudo
# Use sudo
sudo docker ps

# یا خروج و ورود مجدد بعد از افزودن به گروه
# Or logout and login after group addition
```

### مشکل: پورت اشغال است
**Problem: Port already in use**

```bash
# پیدا کردن پروسس استفاده‌کننده از پورت
# Find process using port
sudo lsof -i :3000

# متوقف کردن پروسس
# Kill process
sudo kill -9 <PID>
```

---

## 📚 منابع آموزشی / Learning Resources

- [مستندات رسمی داکر / Docker Official Docs](https://docs.docker.com/)
- [داکر هاب / Docker Hub](https://hub.docker.com/)
- [آموزش داکر کامپوز / Docker Compose Tutorial](https://docs.docker.com/compose/)
- [بهترین شیوه‌ها / Best Practices](https://docs.docker.com/develop/dev-best-practices/)

---

## 🎓 مراحل بعدی / Next Steps

1. ✅ مطالعه `README_DOCKER.md` برای جزئیات بیشتر
   Read `README_DOCKER.md` for more details

2. ✅ سفارشی‌سازی فایل‌های پیکربندی برای پروژه خود
   Customize configuration files for your project

3. ✅ ایجاد فایل `.env` برای متغیرهای محیطی
   Create `.env` file for environment variables

4. ✅ تست و اجرای برنامه خود در داکر
   Test and run your application in Docker

5. ✅ راه‌اندازی CI/CD برای استقرار خودکار
   Setup CI/CD for automated deployment

---

## 📞 پشتیبانی / Support

در صورت بروز مشکل:
- لاگ‌های داکر را بررسی کنید: `cat /tmp/dockerd.log`
- به مستندات رسمی مراجعه کنید
- از کامیونیتی داکر کمک بگیرید

If you encounter issues:
- Check Docker logs: `cat /tmp/dockerd.log`
- Refer to official documentation
- Ask Docker community for help

---

**تاریخ راه‌اندازی / Setup Date:** 2025-12-18  
**وضعیت / Status:** ✅ نصب و پیکربندی کامل / Fully Installed & Configured
