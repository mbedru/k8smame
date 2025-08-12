# Base image
FROM node:18-alpine

# Set working directory
WORKDIR /app

# copy package.json and package-lock.json first
COPY package*.json ./

# install dependencies
RUN npm install

# copy the rest of the application
COPY . .

# Tell Docket what port our app uses
EXPOSE 3000

# Command to start our application (in CMD we are telling the container what command we want to be run when the container is launched)
CMD ["node", "app/app.js"]
