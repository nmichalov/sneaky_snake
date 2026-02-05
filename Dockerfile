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
    graphicsmagick \
    ffmpeg \
    libreoffice \
    inkscape \
    gimp \
    texlive-full \
    ghostscript \
    fonts-liberation \
    fonts-dejavu \
    fonts-freefont-ttf \
    fonts-noto \
    fonts-noto-cjk \
    fonts-noto-color-emoji \
    libmagickwand-dev \
    libpq-dev \
    postgresql-client \
    default-mysql-client \
    redis-tools \
    memcached \
    curl \
    wget \
    vim \
    nano \
    emacs \
    net-tools \
    iputils-ping \
    traceroute \
    dnsutils \
    telnet \
    openssh-client \
    git \
    subversion \
    mercurial \
    zip \
    unzip \
    bzip2 \
    xz-utils \
    p7zip-full \
    unrar-free \
    tree \
    htop \
    strace \
    tcpdump \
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
