

# FROM node:18-alpine

# # Set working directory
# WORKDIR /app

# ARG REACT_APP_API_URL

# ENV REACT_APP_API_URL=$REACT_APP_API_URL

# # Copy package files
# COPY package*.json ./

# # Install dependencies
# RUN npm install 

# # Copy application files
# COPY . .
# EXPOSE 8080

# # Build the application
# RUN npm run build

# # Set the command to run the application
# CMD ["npm", "start"]


# Use the official Node.js 18 image as the base image
FROM node:18-alpine

# Set the working directory
WORKDIR /app

# Set the environment variable
ARG VITE_API_URL
ENV VITE_API_URL=$VITE_API_URL

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application files
COPY . .

# Expose the port Vite runs on (typically 3000 for development)
EXPOSE 3000

# Build the application
RUN npm run build

# Use a lightweight web server to serve the built files (e.g., serve)
RUN npm install -g serve

# Set the command to run the application
CMD ["serve", "-s", "dist"]
