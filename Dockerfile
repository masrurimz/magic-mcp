FROM oven/bun:alpine

WORKDIR /app

# Copy package files
COPY package.json bun.lockb ./

# Install dependencies
RUN bun install

# Copy application code
COPY . .

# Build TypeScript
RUN bun run build

# Command will be provided by smithery.yaml
CMD ["bun", "dist/index.js"] 