# Use Python 3.12
FROM python:3.12-slim
# Set working directory
WORKDIR /app
# Copy dependency list
COPY requirements.txt .
# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt
# Copy application code
COPY app/ .
# Store Git commit information
ARG GIT_SHA=unknown
ENV GIT_SHA=${GIT_SHA}
# Create a non-root user
RUN useradd --create-home appuser
USER appuser
# Application port
EXPOSE 8080
# Check application health
HEALTHCHECK --interval=30s --timeout=5s \
    CMD python -c "import urllib.request; urllib.request.urlopen('http://127.0.0.1:8080/health', timeout=3)" || exit 1
# Start FastAPI
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]

