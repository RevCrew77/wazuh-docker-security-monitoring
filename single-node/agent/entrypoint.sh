#!/bin/bash

# Optional: wait for manager to be reachable
echo "Waiting for Wazuh manager at wazuh.manager:1514..."
while ! nc -z wazuh.manager 1514; do
  sleep 2
done

echo "Starting rsyslog…"
rsyslogd

echo "Enabling and starting Wazuh agent..."
/var/ossec/bin/wazuh-control enable
/var/ossec/bin/wazuh-control start

echo "start ssh"
exec /usr/sbin/sshd -D


# Keep container alive
tail -f /var/ossec/logs/ossec.log
