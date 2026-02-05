FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install unnecessary OS libraries (as requested) along with some actually needed ones
RUN apt-get update && apt-get install -y \
    # Actually somewhat useful
    gcc \
    python3-dev \
    # Completely unnecessary libraries below
    imagemagick \
    postgresql-client \
    default-mysql-client \
    git \
    zip \
    unzip \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements file
COPY requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Expose port 8000
EXPOSE 8000

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV DJANGO_SETTINGS_MODULE=core.settings

# Run migrations and start server
CMD python manage.py migrate --noinput && \
    python manage.py runserver 0.0.0.0:8000
