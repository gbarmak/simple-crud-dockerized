# Stage 1: build the application

FROM node:latest AS deps
WORKDIR /app
COPY package*.json ./
RUN npm install   # Runs in /app

# Stage 2: build the application

FROM node:latest
WORKDIR /app
COPY --from=deps /app/node_modules ./node_modules
# Copy app source files from the local build context into the image
COPY . .
EXPOSE 3000
CMD ["node","app.js"]