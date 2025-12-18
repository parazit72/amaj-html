#!/bin/bash

# اسکریپت نصب Docker روی سرور لینوکس
# این اسکریپت Docker و Docker Compose را نصب می‌کند

set -e

echo "=========================================="
echo "شروع نصب Docker..."
echo "=========================================="

# بررسی اینکه آیا کاربر root است یا sudo دارد
if [ "$EUID" -ne 0 ]; then 
    echo "لطفاً این اسکریپت را با sudo اجرا کنید"
    exit 1
fi

# به‌روزرسانی پکیج‌ها
echo "به‌روزرسانی پکیج‌های سیستم..."
apt-get update

# حذف نسخه‌های قدیمی Docker (در صورت وجود)
echo "حذف نسخه‌های قدیمی Docker..."
apt-get remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

# نصب پکیج‌های مورد نیاز
echo "نصب پکیج‌های مورد نیاز..."
apt-get install -y \
    ca-certificates \
    curl \
    gnupg \
    lsb-release

# اضافه کردن GPG key رسمی Docker
echo "اضافه کردن GPG key Docker..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

# تشخیص نسخه سیستم عامل
. /etc/os-release
ARCH=$(dpkg --print-architecture)

# اضافه کردن repository Docker
echo "اضافه کردن repository Docker..."
echo \
  "deb [arch=${ARCH} signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(lsb_release -cs) stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null

# به‌روزرسانی پکیج‌ها
apt-get update

# نصب Docker Engine, Docker CLI, و Containerd
echo "نصب Docker Engine..."
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# راه‌اندازی سرویس Docker
echo "راه‌اندازی سرویس Docker..."
systemctl start docker
systemctl enable docker

# اضافه کردن کاربر فعلی به گروه docker (برای اجرای دستورات بدون sudo)
if [ -n "$SUDO_USER" ]; then
    echo "اضافه کردن کاربر $SUDO_USER به گروه docker..."
    usermod -aG docker $SUDO_USER
else
    echo "اضافه کردن کاربر root به گروه docker..."
    usermod -aG docker root
fi

# بررسی نسخه Docker
echo "=========================================="
echo "نصب با موفقیت انجام شد!"
echo "=========================================="
docker --version
docker compose version

echo ""
echo "=========================================="
echo "نکات مهم:"
echo "=========================================="
echo "1. برای استفاده از Docker بدون sudo، از سیستم خارج شوید و دوباره وارد شوید"
echo "2. برای تست نصب، دستور زیر را اجرا کنید:"
echo "   docker run hello-world"
echo "3. برای مشاهده وضعیت Docker:"
echo "   systemctl status docker"
echo "=========================================="
