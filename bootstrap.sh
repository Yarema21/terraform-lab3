#!/bin/bash
# Налаштування логування для діагностики
exec > >(tee -a /var/log/user-data.log | logger -t user-data -s 2>/dev/console) 2>&1

echo "[ІНФО] Початок налаштування сервера..."

# 1. Оновлення та встановлення Apache2 
apt-get update -y
apt-get install -y apache2

# 2. Зміна порту на той, що вказаний у варіанті (8081) 
sed -i "s/Listen 80/Listen ${WEB_PORT}/" /etc/apache2/ports.conf

# 3. Створення папки сайту та індексної сторінки 
mkdir -p ${DOC_ROOT}
cat <<EOF > ${DOC_ROOT}/index.html
<!DOCTYPE html>
<html lang="uk">
<head>
    <meta charset="UTF-8">
    <title>Lab 3 - Variant 12</title>
    <style>
        body { font-family: sans-serif; background-color: #f4f4f9; text-align: center; padding: 50px; }
        .box { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); display: inline-block; }
        h1 { color: #2c3e50; }
    </style>
</head>
<body>
    <div class="box">
        <h1>Інфраструктура розгорнута успішно!</h1>
        <p><strong>Студент:</strong> ${STUDENT}</p>
        <p><strong>Варіант:</strong> 12</p>
        <p><strong>Порт:</strong> ${WEB_PORT}</p>
        <p><strong>Шлях:</strong> ${DOC_ROOT}</p>
    </div>
</body>
</html>
EOF

# 4. Налаштування прав та Віртуального хосту 
chown -R www-data:www-data ${DOC_ROOT}
cat <<EOF > /etc/apache2/sites-available/custom-site.conf
<VirtualHost *:${WEB_PORT}>
    ServerName ${SERVER_NAME}
    DocumentRoot ${DOC_ROOT}
    <Directory ${DOC_ROOT}>
        AllowOverride None
        Require all granted
    </Directory>
</VirtualHost>
EOF

# 5. Активація сайту та перезапуск 
a2dissite 000-default.conf
a2ensite custom-site.conf
systemctl restart apache2

echo "[ІНФО] Налаштування завершено!"