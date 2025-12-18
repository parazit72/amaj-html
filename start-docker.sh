#!/bin/bash
# Script to start Docker daemon with proper configuration
# اسکریپت برای راه‌اندازی دیمون داکر با پیکربندی مناسب

echo "Starting Docker daemon..."
echo "راه‌اندازی دیمون داکر..."

# Kill existing Docker daemon if running
# متوقف کردن دیمون داکر در صورت اجرا بودن
sudo pkill -f dockerd 2>/dev/null
sleep 2

# Start Docker daemon with appropriate flags
# راه‌اندازی دیمون داکر با پرچم‌های مناسب
sudo dockerd --iptables=false --storage-driver=vfs > /tmp/dockerd.log 2>&1 &

# Wait for Docker to be ready
# منتظر آماده شدن داکر
echo "Waiting for Docker to be ready..."
echo "در حال انتظار برای آماده شدن داکر..."
sleep 5

# Verify Docker is running
# تأیید اینکه داکر در حال اجرا است
if sudo docker info > /dev/null 2>&1; then
    echo "✅ Docker is running successfully!"
    echo "✅ داکر با موفقیت در حال اجرا است!"
    sudo docker version
else
    echo "❌ Failed to start Docker. Check /tmp/dockerd.log for details."
    echo "❌ راه‌اندازی داکر ناموفق بود. برای جزئیات /tmp/dockerd.log را بررسی کنید."
    exit 1
fi
