FROM node:22.24.0-alpine3.25
WORKDIR /app
COPY graphserver.js .
COPY package.json .
COPY UScities.json .
RUN apk update && \
    apk add --no-cache \
        'busybox>=1.38.0-r12' \
        'busybox-binsh>=1.38.0-r12' \
        'ssl_client>=1.38.0-r12' && \
    npm install
EXPOSE 4000
CMD ["node", "graphserver.js"]   
