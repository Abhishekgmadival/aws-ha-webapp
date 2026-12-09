
#!/bin/bash
set -e

cd /opt/aws-ha-webapp

python3 -m venv venv
./venv/bin/pip install --upgrade pip
./venv/bin/pip install -r requirements.txt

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
