# Base image
FROM python:3.9-slim

# Working directory
WORKDIR /app

# Copy requirements & install
COPY requirements.txt .
RUN pip install -r requirements.txt

# Copy application
COPY . .

# Run app
CMD ["python", "app.py"]