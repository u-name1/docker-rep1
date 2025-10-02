# Use official Node.js image
FROM node:alpine

# Set working directory
WORKDIR /app

# Install a simple static file server
RUN npm install -g serve

# Copy all files to the container
COPY . .

# Expose port 5000
EXPOSE 5000

# Serve Lab4.html on port 5000
CMD ["serve", "-s", ".", "-l", "5000"]
