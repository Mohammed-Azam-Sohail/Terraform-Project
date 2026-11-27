#!/bin/bash

set -e

dnf install -y nginx

# Create website
cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Terraform AWS Deployment</title>
</head>
<body>
    <h1>Hello from AWS!</h1>
    <p>This page is deployed through Terraform.</p>
    <p>Web Server: Nginx</p>
    <p>Operating System: Amazon Linux 2023</p>
</body>
</html>
HTML

systemctl enable nginx
systemctl start nginx