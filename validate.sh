
#!/bin/bash
set -e

for i in {1..20}; do
    if curl -fsS http://localhost:8080/health; then
        echo "Application health check successful"
        exit 0
    fi
    sleep 5
done

echo "Application health check failed"
exit 1

