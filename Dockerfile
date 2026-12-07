FROM python:3.11-slim

# Install websockify
RUN pip install --no-cache-dir websockify

# Render automatically sets the PORT environment variable (defaulting to 10000).
# TARGET_HOST and TARGET_PORT will be set in Render's Environment Variables.
CMD ["sh", "-c", "websockify 0.0.0.0:${PORT:-10000} ${TARGET_HOST}:${TARGET_PORT}"]
