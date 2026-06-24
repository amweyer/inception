

#NGINX DOCKERFILE

FROM debian:bookworm

# docker build -t nginx .

# docker run -it nginx
# docker run -it -p 8080:443 nginx


RUN apt update -y && apt upgrade -y
RUN apt install nginx -y
RUN apt install vim -y
RUN apt install curl -y
RUN apt install openssl -y

RUN mkdir /etc/nginx/ssl

RUN openssl req -x509 -newkey rsa:4096 -keyout /etc/nginx/ssl/inception.key -out /etc/nginx/ssl/inception.crt -nodes -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=amweyer.42.fr/UID=amweyer"

# RUN mkdir -p /var/run/nginx

COPY conf/nginx.conf /etc/nginx/nginx.conf  
COPY conf/index.html /var/www/html/index.html  

RUN chmod 755 /var/www/html
RUN chown -R www-data:www-data /var/www/html

CMD [ "nginx", "-g", "daemon off;" ]