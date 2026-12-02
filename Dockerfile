FROM node:22-alpine
RUN apk add --no-cache unzip
COPY hotel-concierge-app.zip /tmp/app.zip
RUN unzip -q /tmp/app.zip -d /app && rm /tmp/app.zip
ENV DATA_DIR=/data
WORKDIR /app/hotel-concierge-app/server
CMD ["node", "server.js"]
