#!/bin/bash
set -e

cd /opt/aws-ha-webapp

# Remove Python packages copied by the old CodeBuild artifact
rm -rf bin
rm -rf blinker blinker-*.dist-info
rm -rf click click-*.dist-info
rm -rf flask flask-*.dist-info
rm -rf itsdangerous itsdangerous-*.dist-info
rm -rf jinja2 jinja2-*.dist-info
rm -rf markupsafe markupsafe-*.dist-info
rm -rf werkzeug werkzeug-*.dist-info

# Create virtual environment
python3 -m venv venv

# Install application dependencies
./venv/bin/pip install --upgrade pip
./venv/bin/pip install -r requirements.txt

# Create systemd service
cat > /etc/systemd/system/aws-ha-webapp.service <<'EOF'
[Unit]
Description=AWS HA Flask Web Application
After=network.target

[Service]
User=root
WorkingDirectory=/opt/aws-ha-webapp
ExecStart=/opt/aws-ha-webapp/venv/bin/python /opt/aws-ha-webapp/app.py
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable aws-ha-webapp
