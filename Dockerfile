FROM node:20

# Set working directory ,This sets the working directory inside the container to /app
# All subsequent commands (like COPY, RUN, etc.) will execute from this directory.
WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy app files  , Copies the rest of your project’s files into the /app directory inside the container.
COPY . .   

# Expose port
EXPOSE 3000

# Start in dev mode with nodemon
CMD ["npm", "run", "dev"]
