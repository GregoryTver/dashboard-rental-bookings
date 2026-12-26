FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html
COPY data/ /usr/share/nginx/html/data/

EXPOSE 80

HEALTHCHECK --interval=10s --timeout=5s --retries=3 --start-period=3s \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
