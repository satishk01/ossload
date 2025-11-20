FROM docker-****.******ctory.*****************************************

# Create app directory
WORKDIR /usr/src/app

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
#COPY package*.json ./
COPY node_modules node_modules

# Install dependencies
#RUN npm ci --only=production

# Bundle app source (excluding deploy folder)
COPY src src

# Expose the port the app runs on
EXPOSE 8000

# Define environment variable
ENV NODE_ENV=production

# Run the application
CMD ["node", "src/load-index-vehicle.js"]
#or
# Run the application
CMD ["node", "src/load-index-detail.js"]