# Stage 1: Build stage
FROM python:3.11-slim AS builder

ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Install dependencies in this stage
COPY requirements.txt .
RUN pip install -r requirements.txt

# Stage 2: Runtime stage  
FROM python:3.11-slim

ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Copy installed packages from builder stage
COPY --from=builder /usr/local/lib/python3.11/site-packages /usr/local/lib/python3.11/site-packages
COPY --from=builder /usr/local/bin /usr/local/bin

# Copy your app
COPY . .

EXPOSE 8000

CMD ["python","manage.py","runserver","0.0.0.0:8000"]