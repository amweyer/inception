

#NGINX MARIADB

FROM debian:bookworm

RUN apt update -y && apt upgrade -y
RUN apt install mariadb-server -y

COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf
COPY tools/setup.sh /setup.sh

RUN chmod +x /setup.sh

ENTRYPOINT ["/setup.sh"]

# docker build -t mariadb .
# docker build -it mariadb

# docker run -it mariadb /bin/bash

# Supprimer l'image et tout rebuilder propre
# docker rmi -f mariadb
# docker build -t mariadb .
# docker run -it mariadb