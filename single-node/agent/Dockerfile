FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y curl gnupg apt-transport-https lsb-release netcat sudo openssh-server iptables rsyslog

# Add Wazuh repo
RUN curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | apt-key add - && \
    echo "deb https://packages.wazuh.com/4.x/apt stable main" | tee /etc/apt/sources.list.d/wazuh.list

RUN apt-get update && apt-get install -y wazuh-agent

RUN mkdir /var/run/sshd && \
 touch /var/log/auth.log && chmod 640 /var/log/auth.log && \
 chown syslog:adm /var/log/auth.log && \
  sed -ri 's/^#auth,authpriv\.*/auth,authpriv.* \/var\/log\/auth.log/' /etc/rsyslog.d/50-default.conf && \
 sed -i 's/^#*LogLevel .*/LogLevel VERBOSE/' /etc/ssh/sshd_config || echo 'LogLevel VERBOSE' >> /etc/ssh/sshd_config && \
 sed -i 's/^#*SyslogFacility .*/SyslogFacility AUTH/' /etc/ssh/sshd_config || echo 'SyslogFacility AUTH' >> /etc/ssh/sshd_config


RUN useradd -m -s /bin/bash demouser \
 && mkdir -p /home/demouser/.ssh \
 && chown demouser:demouser /home/demouser/.ssh \
 && echo 'demouser ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers.d/demouser

RUN sed -ri 's/^#?PermitRootLogin\s+.*/PermitRootLogin no/' /etc/ssh/sshd_config \
 && sed -ri 's/^#?PasswordAuthentication\s+.*/PasswordAuthentication yes/' /etc/ssh/sshd_config \
 && sed -ri 's/^#?ChallengeResponseAuthentication\s+.*/ChallengeResponseAuthentication yes/' /etc/ssh/sshd_config \
 && sed -ri 's/^#?UsePAM\s+.*/UsePAM yes/' /etc/ssh/sshd_config
# Copy entrypoint
COPY entrypoint.sh /entrypoint.sh
COPY ./root-ca.pem /usr/local/share/ca-certificates/root-ca.crt

RUN update-ca-certificates && chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
