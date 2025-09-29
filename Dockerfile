# Base image — lightweight Python runtime
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy dependency file first (for caching)
COPY requirements.txt .

# Install dependencies without cache
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application code
COPY . .

# Set environment variables for Flask
ENV FLASK_APP=app.py
ENV FLASK_ENV=production

# Create and switch to a non-root user for security
RUN useradd -m appuser
USER appuser

# Expose Flask port
EXPOSE 5000

# Use gunicorn as production server
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]
