#!/bin/bash
export DEBIAN_FRONTEND=noninteractive

# 1. Install Apache and PHP
# This is robust: Apache starts automatically and listens on Port 80
apt-get update -y
apt-get install -y apache2 php libapache2-mod-php

# 2. Remove the default "It Works" page
rm /var/www/html/index.html

# 3. Create our "What Is My Time" PHP App
cat <<EOF > /var/www/html/index.php
<!DOCTYPE html>
<html>
<head>
    <title>What Is My Time?</title>
    <style>
        body { font-family: sans-serif; text-align: center; margin-top: 50px; }
        h1 { color: #232f3e; }
        .box { border: 1px solid #ccc; padding: 20px; display: inline-block; border-radius: 10px; }
    </style>
</head>
<body>
    <div class="box">
        <h1>☁️ What Is My Time?</h1>
        <h2>Current Time: <?php echo date('H:i:s'); ?></h2>
        
        <p>Served by Private Instance:</p>
        <h3><?php echo shell_exec('hostname -I'); ?></h3>
        
        <p style="color: green;">Status: Healthy ✅</p>
    </div>
</body>
</html>
EOF

# 4. Restart Apache to be sure
systemctl restart apache2