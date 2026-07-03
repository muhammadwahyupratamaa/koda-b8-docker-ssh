FROM ubuntu:latest

RUN apt update && \
    apt install -y openssh-server

RUN useradd -m -s /bin/bash pra

RUN echo "pra:123456" | chpasswd

RUN sed -i 's/#Port 22/Port 8080/' /etc/ssh/sshd_config

RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication no/' /etc/ssh/sshd_config

RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin no/' /etc/ssh/sshd_config

RUN mkdir -p /home/pra/.ssh

COPY id_ed25519.pub /home/pra/.ssh/authorized_keys

RUN chmod 700 /home/pra/.ssh

RUN chmod 600 /home/pra/.ssh/authorized_keys

RUN chown -R pra:pra /home/pra/.ssh

EXPOSE 8080

CMD ["/usr/sbin/sshd", "-D"]

