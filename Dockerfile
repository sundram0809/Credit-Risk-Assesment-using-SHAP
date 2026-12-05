
# 1. Python base image
FROM python:3.12-slim

# 2. Working directory
WORKDIR /app

# 3. Copy requirements
COPY requirements.txt .

# 4. Increase pip timeout and retry settings
ENV PIP_DEFAULT_TIMEOUT=300
ENV PIP_RETRIES=10

# 5. Upgrade pip
RUN python -m pip install --upgrade pip

# 6. Install project dependencies
RUN pip install --no-cache-dir -r requirements.txt

# 7. Copy application files
COPY . .

# 8. Expose port
EXPOSE 8000

# 9. Run FastAPI
CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000}"]
