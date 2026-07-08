FROM ubuntu:22.04
RUN apt-get update && apt-get install -y openssh-server sudo python3
RUN useradd -m -s /bin/bash ansible &&     echo 'ansible:ansible' | chpasswd &&     usermod -aG sudo ansible
RUN echo 'ansible ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers
RUN mkdir /var/run/sshd
# Generar claves host para que SSH inicie sin errores
RUN ssh-keygen -A
EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
