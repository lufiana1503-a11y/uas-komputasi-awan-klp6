FROM node:20-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm install --omit=dev && npm cache clean --force

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=5001
ENV HOST=0.0.0.0
ENV DATA_DIR=/app/data-app

RUN apk add --no-cache wget \
  && addgroup -S appgroup \
  && adduser -S appuser -G appgroup \
  && mkdir -p /app/data-app \
  && chown -R appuser:appgroup /app

COPY --from=deps --chown=appuser:appgroup /app/node_modules ./node_modules
COPY --chown=appuser:appgroup package.json index.js ./
COPY --chown=appuser:appgroup lib ./lib
COPY --chown=appuser:appgroup public ./public
COPY --chown=appuser:appgroup data ./data

USER appuser
EXPOSE 5001

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget -qO- http://127.0.0.1:5001/health >/dev/null || exit 1

CMD ["npm", "start"]
