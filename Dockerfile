FROM node:20-slim

# Install the official MercuryWorkshop Wisp server
RUN npm install -g @mercuryworkshop/wisp-js

wisp.options.wisp_version = 1;
# Bind to 0.0.0.0 and Render's $PORT
CMD ["sh", "-c", "wisp-js-server --host 0.0.0.0 --port ${PORT:-10000}"]
