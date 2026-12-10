# A typical app image: a Node base, dependencies from a lockfile, a build step.
# No layer cache is kept between jobs and the build uses --no-cache, so every
# run is a cold build.
FROM node:22-bookworm-slim
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --no-audit --no-fund
COPY . .
RUN node -e "require('express'); console.log('ok')"
