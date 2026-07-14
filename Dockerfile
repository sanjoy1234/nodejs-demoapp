FROM node:22-alpine AS builder
WORKDIR /build
COPY src/src/package*.json ./
RUN npm ci --omit=dev || npm install --omit=dev
COPY src/src/ .

FROM node:22-alpine AS runtime
WORKDIR /app
ENV NODE_ENV=production
COPY --from=builder /build /app
USER node
EXPOSE 3000
CMD ["npm","start"]
