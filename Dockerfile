# Multi-stage Dockerfile for Flask Hello World Application
# Stage 1: Build stage - Install dependencies and prepare application
FROM python:3.11-slim AS builder

# Set environment variables for Python
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_CACHE_DIR=/tmp/uv-cache

# Install system dependencies and uv
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/* \
    && curl -LsSf https://astral.sh/uv/install.sh | sh \
    && mv /root/.local/bin/* /usr/local/bin/

# Create a non-root user for security
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Set working directory
WORKDIR /app

# Copy dependency files first for better caching
COPY pyproject.toml uv.lock ./

# Install Python dependencies using uv with production dependencies
RUN uv sync --frozen --extra prod

# Stage 2: Production stage - Create slim production image
FROM python:3.11-slim AS production

# Set environment variables for production
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app

# Install curl for healthcheck
RUN apt-get update && apt-get install -y \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Create the same non-root user as in builder stage
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Copy Python environment from builder stage
COPY --from=builder /app/.venv /app/.venv

# Set working directory
WORKDIR /app

# Copy application code
COPY --chown=appuser:appuser app.py wsgi.py gunicorn.conf.py ./
COPY --chown=appuser:appuser templates/ templates/

# Switch to non-root user for security
USER appuser

# Expose the port the app runs on
EXPOSE 5000

# Health check to ensure the application is running
HEALTHCHECK --interval=30s --timeout=30s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:5000/api/hello || exit 1

# Run the application with Gunicorn production server
CMD ["/app/.venv/bin/gunicorn", "-c", "gunicorn.conf.py", "wsgi:app"]
