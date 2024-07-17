

FROM node:18-alpine

# Set working directory
WORKDIR /app

ARG REACT_APP_API_URL

ENV REACT_APP_API_URL=$REACT_APP_API_URL

# Copy package files
COPY package*.json ./

# Install dependencies
RUN yarn 

# Copy application files
COPY . .
EXPOSE 8080

# Build the application
RUN yarn build

# Set the command to run the application
CMD ["yarn", "start"]