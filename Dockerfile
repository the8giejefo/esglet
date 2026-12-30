FROM node:22-slim
RUN apt-get update && apt-get install -y unzip
WORKDIR /app
COPY eaglet-proxy.zip .
RUN unzip eaglet-proxy.zip && npm install
CMD ["npm", "start"]
