# --- Build Stage ---
# This stage installs dependencies and builds the application.
FROM node:20-alpine AS builder

WORKDIR /usr/src/app

# Copy package files and install dependencies
# This is done in a separate layer to leverage Docker's layer caching.
COPY app/package*.json ./
RUN npm install

# Copy the rest of the application code
COPY app/ .

# --- Final Stage ---
# This stage creates the final, lean image for runtime.
FROM node:20-alpine

WORKDIR /usr/src/app

# Copy dependencies from the builder stage
COPY --from=builder /usr/src/app/node_modules ./node_modules
# Copy application code from the builder stage
COPY --from=builder /usr/src/app ./

# Expose the port the app runs on
EXPOSE 3000

# The command to run the application
CMD [ "node", "app.js" ]

