
#!/bin/bash
set -e

systemctl daemon-reload
systemctl enable aws-ha-webapp
systemctl restart aws-ha-webapp
