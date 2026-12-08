FROM node:20-alpine
WORKDIR /app
RUN npm install -g @mercuryworkshop/wisp-js

# Bind to 0.0.0.0 and Render's $PORT
CMD ["sh", "-c", "wisp-js-server --host 0.0.0.0 --port ${PORT:-10000}"]
