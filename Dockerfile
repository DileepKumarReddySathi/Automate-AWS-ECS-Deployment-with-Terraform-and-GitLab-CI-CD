# Stage 1: Build application
FROM node:18-alpine AS builder
WORKDIR /app
COPY app/package.json ./
RUN npm install --only=production
COPY app/ ./

# Stage 2: Create final production image
FROM node:18-alpine
WORKDIR /app
COPY --from=builder /app ./
ENV PORT=80
EXPOSE 80
CMD ["node", "index.js"]
