# راه اندازی داکر برای این پروژه

این فایل‌ها برای اجرای پروژه روی داکر آماده شده‌اند.

## پیش‌نیازها

ابتدا باید Docker و Docker Compose را روی سرور خود نصب کنید.

### نصب داکر روی اوبونتو (سرور لینوکس)

```bash
# به‌روزرسانی پکیج‌ها
sudo apt-get update

# نصب پیش‌نیازها
sudo apt-get install \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# افزودن کلید رسمی GPG داکر
sudo mkdir -m 0755 -p /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

# تنظیم مخزن داکر
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# نصب موتور داکر
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

## اجرای پروژه

بعد از نصب داکر، می‌توانید با دستور زیر پروژه را اجرا کنید:

```bash
docker compose up -d
```

این دستور وب‌سایت را روی پورت **8080** اجرا می‌کند. می‌توانید با آدرس `http://YOUR_SERVER_IP:8080` به آن دسترسی داشته باشید.

## فایل‌ها

- `Dockerfile`: تنظیمات مربوط به ساخت ایمیج داکر (شامل PHP و آپاچی).
- `docker-compose.yml`: تنظیمات مربوط به اجرای کانتینر.
