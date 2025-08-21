FROM node:19

RUN apt-get update && apt-get install -y netcat-traditional
WORKDIR /app
COPY package*.json ./
COPY wait-for-it.sh /app/wait-for-it.sh
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "start"]