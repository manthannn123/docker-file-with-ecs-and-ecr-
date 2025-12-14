FROM nginx:latest
RUN rm -rf /usr/share/nginx/html/*
RUN apt  update -y
RUN apt install git -y
RUN git clone https://github.com/manthannn123/website.git /usr/share/nginx/html
EXPOSE 80
