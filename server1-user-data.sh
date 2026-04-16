#!/bin/bash
dnf -y update
dnf -y install nginx
cat > /usr/share/nginx/html/index.html <<'EOF'
<html>
  <body style="font-family: Arial; text-align:center; margin-top:60px;">
    <h1>Server 1</h1>
    <p>TechX AWS ALB Demo</p>
  </body>
</html>
EOF
echo OK > /usr/share/nginx/html/health
systemctl enable nginx
systemctl restart nginx