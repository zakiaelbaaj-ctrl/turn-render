FROM ubuntu:22.04

RUN apt update && apt install -y coturn

COPY turnserver.conf /etc/turnserver.conf

CMD ["turnserver", "-c", "/etc/turnserver.conf", "-v"]
