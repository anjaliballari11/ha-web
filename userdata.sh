#!/bin/bash
set -euxo pipefail

dnf install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Highly Available Web App</title>
</head>
<body>
    <h1>Highly Available Web Application</h1>
    <h2>Deployed using Terraform on AWS</h2>
    <p>EC2 + ALB + Auto Scaling</p>
</body>
</html>
EOF