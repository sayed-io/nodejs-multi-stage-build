# Node.js Multi-Stage Docker Build

## Project Overview

This project demonstrates how to containerize a Node.js application using Docker multi-stage builds.

The application uses Express.js to create a simple web server that returns a message when accessed through a browser.

Docker multi-stage builds separate the application preparation stage from the final runtime stage. This helps keep the final Docker image clean and avoids carrying unnecessary build files into production.

## Technologies Used

- Docker
- Node.js
- Express.js
- Alpine Linux

## Project Architecture

This project uses a two-stage Docker build:

1. **Build Stage:** Installs the required Node.js dependencies and prepares the application files.
2. **Production Stage:** Uses a fresh Node.js image and copies only the required application files and dependencies from the build stage.

## Project Structure

```text
nodejs-multi-stage-build/
¦
+-- server.js
+-- package.json
+-- package-lock.json
+-- Dockerfile
+-- .dockerignore
+-- README.md
```

## Application Features

- Simple Express.js web application.
- Docker multi-stage build implementation.
- Separate build and production stages.
- Dependency installation using npm.
- Lightweight Node.js Alpine image.
- Runs the application inside a Docker container.
- Exposes the application on port 3000.
- Runs the application using a non-root Node.js user.

## Prerequisites

Make sure the following tools are installed:

- Docker
- Node.js
- npm

Verify the installations:

```bash
docker --version
node --version
npm --version
```

## Setup and Installation

### 1. Clone the repository

```bash
git clone https://github.com/sayed-io/nodejs-multi-stage-build.git
```

### 2. Navigate to the project directory

```bash
cd nodejs-multi-stage-build
```

### 3. Install dependencies

```bash
npm install
```

This installs Express.js and generates the package-lock.json file.

## Docker Multi-Stage Build

The Dockerfile contains two stages.

### Stage 1: Build Stage

```dockerfile
FROM node:24-alpine AS build-stage

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY server.js .
```

This stage installs production dependencies and prepares the application.

### Stage 2: Production Stage

```dockerfile
FROM node:24-alpine AS production-stage

WORKDIR /app

ENV NODE_ENV=production

COPY --from=build-stage /app/package.json ./package.json
COPY --from=build-stage /app/node_modules ./node_modules
COPY --from=build-stage /app/server.js ./server.js

EXPOSE 3000

USER node

CMD ["node", "server.js"]
```

This stage creates the final runtime image by copying only the necessary application files and dependencies from the build stage.

## Build the Docker Image

Run the following command:

```bash
docker build -t nodejs-multi-stage:v1 .
```

This builds the Docker image using both stages defined in the Dockerfile.

## Run the Docker Container

```bash
docker run -d \
  --name node-multi-stage-app \
  -p 3000:3000 \
  nodejs-multi-stage:v1
```

The application runs inside the container and maps port 3000 to port 3000 on the host machine.

## Access the Application

Open your browser:

```text
http://localhost:3000
```

Expected output:

```text
Hello from Node.js - Multi-Stage Docker Build!
```

You can also test the application using curl:

```bash
curl http://localhost:3000
```

## Verify the Container

Check running containers:

```bash
docker ps
```

View application logs:

```bash
docker logs node-multi-stage-app
```

Check the Docker image:

```bash
docker images nodejs-multi-stage
```

## Cleanup

Stop the running container:

```bash
docker stop node-multi-stage-app
```

Remove the container:

```bash
docker rm node-multi-stage-app
```

## What I Learned

Through this project, I gained practical experience with:

- Understanding Docker multi-stage builds.
- Separating build and runtime environments.
- Creating Docker images using multiple stages.
- Managing Node.js dependencies using npm.
- Using lightweight Alpine-based Docker images.
- Copying files between Docker build stages.
- Setting production environment variables.
- Running containers as a non-root user.
- Exposing application ports and testing containers.

## Author

**GitHub:** [sayed-io](https://github.com/sayed-io)

**Project:** Node.js Multi-Stage Docker Build
