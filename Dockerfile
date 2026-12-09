# Serves one of the static sites in this repo with nginx.
# Pick the site with the SITE build arg: "nel" or "damian".
FROM nginx:1.27-alpine

ARG SITE
RUN test -n "$SITE" || (echo "SITE build arg is required (nel or damian)" && exit 1)

COPY nginx.conf /etc/nginx/conf.d/default.conf

# Contents of the site folder go to the web root, so index.html and img/ sit at /.
RUN rm -rf /usr/share/nginx/html/*
COPY ${SITE}/ /usr/share/nginx/html/

EXPOSE 80
