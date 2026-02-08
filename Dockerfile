#node base image
FROM node:12.2.0-alpine

#working directory
WORKDIR /node

#Copy the code
COPY . .

#install the dependencies
RUN npm install
RUN npm run test
EXPOSE 8000

#Run the code
CMD ["node","app.js"]
