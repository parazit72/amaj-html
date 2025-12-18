# راه‌اندازی Docker روی سرور

این راهنما شامل دستورالعمل‌های کامل برای نصب و راه‌اندازی Docker روی سرور لینوکس است.

## پیش‌نیازها

- سیستم عامل: Ubuntu/Debian Linux
- دسترسی root یا sudo
- اتصال به اینترنت

## روش نصب

### روش 1: استفاده از اسکریپت خودکار (پیشنهادی)

1. دانلود و اجرای اسکریپت نصب:

```bash
chmod +x install-docker.sh
sudo ./install-docker.sh
```

2. پس از اتمام نصب، از سیستم خارج شوید و دوباره وارد شوید تا تغییرات گروه docker اعمال شود.

3. تست نصب:

```bash
docker run hello-world
```

### روش 2: نصب دستی

اگر می‌خواهید به صورت دستی نصب کنید، مراحل زیر را دنبال کنید:

```bash
# به‌روزرسانی پکیج‌ها
sudo apt-get update

# نصب پکیج‌های مورد نیاز
sudo apt-get install -y ca-certificates curl gnupg lsb-release

# اضافه کردن GPG key
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg

# اضافه کردن repository
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# نصب Docker
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# راه‌اندازی Docker
sudo systemctl start docker
sudo systemctl enable docker

# اضافه کردن کاربر به گروه docker
sudo usermod -aG docker $USER
```

## دستورات مفید Docker

### مدیریت کانتینرها

```bash
# مشاهده کانتینرهای در حال اجرا
docker ps

# مشاهده تمام کانتینرها
docker ps -a

# متوقف کردن کانتینر
docker stop <container_id>

# راه‌اندازی کانتینر
docker start <container_id>

# حذف کانتینر
docker rm <container_id>

# مشاهده لاگ‌های کانتینر
docker logs <container_id>
```

### مدیریت تصاویر

```bash
# مشاهده تصاویر نصب شده
docker images

# دانلود یک تصویر
docker pull <image_name>

# حذف تصویر
docker rmi <image_id>
```

### Docker Compose

```bash
# راه‌اندازی سرویس‌ها
docker compose up -d

# متوقف کردن سرویس‌ها
docker compose down

# مشاهده وضعیت سرویس‌ها
docker compose ps

# مشاهده لاگ‌ها
docker compose logs

# بازسازی و راه‌اندازی مجدد
docker compose up -d --build
```

## پیکربندی Docker

### تغییر محل ذخیره‌سازی Docker

اگر می‌خواهید محل ذخیره‌سازی Docker را تغییر دهید:

1. ویرایش فایل `/etc/docker/daemon.json`:

```bash
sudo mkdir -p /etc/docker
sudo nano /etc/docker/daemon.json
```

2. اضافه کردن محتوای زیر:

```json
{
  "data-root": "/path/to/new/location"
}
```

3. راه‌اندازی مجدد Docker:

```bash
sudo systemctl restart docker
```

### تنظیمات پیشرفته

برای تنظیمات بیشتر، فایل `/etc/docker/daemon.json` را ویرایش کنید:

```json
{
  "log-driver": "json-file",
  "log-opts": {
    "max-size": "10m",
    "max-file": "3"
  },
  "storage-driver": "overlay2"
}
```

## عیب‌یابی

### بررسی وضعیت سرویس Docker

```bash
sudo systemctl status docker
```

### مشاهده لاگ‌های Docker

```bash
sudo journalctl -u docker.service
```

### تست اتصال

```bash
docker info
docker version
```

## امنیت

### نکات امنیتی مهم:

1. **فقط کاربران مورد اعتماد را به گروه docker اضافه کنید**
   - دسترسی به Docker معادل دسترسی root است

2. **استفاده از Docker Compose برای مدیریت سرویس‌ها**
   - راحت‌تر و امن‌تر از اجرای دستی کانتینرها

3. **استفاده از تصاویر رسمی و به‌روز**
   - از تصاویر Docker Hub رسمی استفاده کنید

4. **محدود کردن دسترسی شبکه**
   - از شبکه‌های Docker برای جداسازی سرویس‌ها استفاده کنید

## منابع بیشتر

- [مستندات رسمی Docker](https://docs.docker.com/)
- [Docker Compose Documentation](https://docs.docker.com/compose/)
- [Docker Security Best Practices](https://docs.docker.com/engine/security/)

## پشتیبانی

در صورت بروز مشکل، لاگ‌های سیستم را بررسی کنید:

```bash
sudo journalctl -u docker.service -n 50
```
