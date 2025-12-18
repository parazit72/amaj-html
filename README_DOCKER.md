# Docker Setup Guide / راهنمای راه‌اندازی داکر

## English

### Docker Installation Complete! ✅

Docker has been successfully installed and configured on your server.

#### Installed Components:
- **Docker Engine**: v29.1.3
- **Docker Compose**: v5.0.0
- **containerd**: v2.2.0
- **runc**: v1.3.4

#### Quick Start Commands:

```bash
# Check Docker version
sudo docker --version

# Check Docker Compose version
sudo docker compose version

# View Docker info
sudo docker info

# Run a test container
sudo docker run --rm hello-world

# List running containers
sudo docker ps

# List all containers
sudo docker ps -a

# List images
sudo docker images

# Pull an image
sudo docker pull nginx:latest

# Run a container with port mapping
sudo docker run -d -p 8080:80 --name my-nginx nginx:latest

# Stop a container
sudo docker stop my-nginx

# Remove a container
sudo docker rm my-nginx

# View container logs
sudo docker logs my-nginx
```

#### Docker Compose Commands:

```bash
# Start services defined in docker-compose.yml
sudo docker compose up -d

# Stop services
sudo docker compose down

# View logs
sudo docker compose logs -f

# Rebuild and restart services
sudo docker compose up -d --build

# List running services
sudo docker compose ps
```

#### Configuration Files:

This repository includes example Docker configuration files:

1. **Dockerfile**: Example multi-stage build for Node.js application
2. **docker-compose.yml**: Multi-service setup with web app, database, cache, and proxy
3. **.dockerignore**: Excludes unnecessary files from Docker build

#### Important Notes:

- Docker daemon is running with `--iptables=false` and `--storage-driver=vfs` due to environment constraints
- Current user has been added to the `docker` group
- For production deployments, consider using overlay2 storage driver if available
- Always use environment variables for sensitive data (passwords, API keys)

#### Next Steps:

1. Customize the example files for your application
2. Create a `.env` file for environment variables
3. Build and run your Docker containers
4. Set up monitoring and logging

---

## فارسی

### نصب داکر با موفقیت انجام شد! ✅

داکر با موفقیت روی سرور شما نصب و پیکربندی شده است.

#### اجزای نصب شده:
- **موتور داکر**: نسخه 29.1.3
- **داکر کامپوز**: نسخه 5.0.0
- **containerd**: نسخه 2.2.0
- **runc**: نسخه 1.3.4

#### دستورات سریع شروع کار:

```bash
# بررسی نسخه داکر
sudo docker --version

# بررسی نسخه داکر کامپوز
sudo docker compose version

# مشاهده اطلاعات داکر
sudo docker info

# اجرای یک کانتینر تستی
sudo docker run --rm hello-world

# لیست کانتینرهای در حال اجرا
sudo docker ps

# لیست تمام کانتینرها
sudo docker ps -a

# لیست تصاویر
sudo docker images

# دانلود یک تصویر
sudo docker pull nginx:latest

# اجرای کانتینر با نگاشت پورت
sudo docker run -d -p 8080:80 --name my-nginx nginx:latest

# متوقف کردن کانتینر
sudo docker stop my-nginx

# حذف کانتینر
sudo docker rm my-nginx

# مشاهده لاگ‌های کانتینر
sudo docker logs my-nginx
```

#### دستورات داکر کامپوز:

```bash
# شروع سرویس‌های تعریف شده در docker-compose.yml
sudo docker compose up -d

# متوقف کردن سرویس‌ها
sudo docker compose down

# مشاهده لاگ‌ها
sudo docker compose logs -f

# بازسازی و راه‌اندازی مجدد سرویس‌ها
sudo docker compose up -d --build

# لیست سرویس‌های در حال اجرا
sudo docker compose ps
```

#### فایل‌های پیکربندی:

این مخزن شامل فایل‌های نمونه پیکربندی داکر است:

1. **Dockerfile**: نمونه ساخت چند مرحله‌ای برای برنامه Node.js
2. **docker-compose.yml**: راه‌اندازی چند سرویسی با وب‌اپ، پایگاه داده، کش و پروکسی
3. **.dockerignore**: حذف فایل‌های غیرضروری از ساخت داکر

#### نکات مهم:

- دیمون داکر با گزینه‌های `--iptables=false` و `--storage-driver=vfs` به دلیل محدودیت‌های محیط اجرا می‌شود
- کاربر فعلی به گروه `docker` اضافه شده است
- برای استقرار در محیط تولید، در صورت امکان از درایور ذخیره‌سازی overlay2 استفاده کنید
- همیشه از متغیرهای محیطی برای داده‌های حساس (رمز عبور، کلیدهای API) استفاده کنید

#### مراحل بعدی:

1. فایل‌های نمونه را برای برنامه خود سفارشی کنید
2. فایل `.env` برای متغیرهای محیطی ایجاد کنید
3. کانتینرهای داکر خود را بسازید و اجرا کنید
4. نظارت و ثبت لاگ را راه‌اندازی کنید

---

## Troubleshooting / عیب‌یابی

### Common Issues / مشکلات رایج:

1. **Permission denied**
   ```bash
   # Solution: Use sudo or re-login after being added to docker group
   # راه‌حل: از sudo استفاده کنید یا پس از اضافه شدن به گروه داکر، مجدد وارد شوید
   ```

2. **Docker daemon not running**
   ```bash
   # Check if Docker is running
   # بررسی اینکه داکر در حال اجرا است یا نه
   ps aux | grep dockerd
   
   # Start Docker manually if needed
   # در صورت نیاز داکر را به صورت دستی راه‌اندازی کنید
   sudo dockerd --iptables=false --storage-driver=vfs &
   ```

3. **Container fails to start**
   ```bash
   # Check logs for errors
   # بررسی لاگ‌ها برای یافتن خطاها
   sudo docker logs <container-name>
   ```

## Resources / منابع

- [Docker Official Documentation](https://docs.docker.com/)
- [Docker Hub](https://hub.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Best Practices](https://docs.docker.com/develop/dev-best-practices/)
