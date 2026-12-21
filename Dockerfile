FROM node:22.24.0-alpine3.25
WORKDIR /app
COPY graphserver.js .
COPY package.json .
COPY UScities.json .
RUN npm install && \
    apk update && \
    apk upgrade --no-cache busybox busybox-binsh ssl_client
EXPOSE 4000
CMD ["node", "graphserver.js"]   
