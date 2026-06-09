# Python base image
FROM python:3.10-slim

# Working directory set karein
WORKDIR /app

# System dependencies (OpenCV ke liye zaroori)
RUN apt-get update && apt-get install -y \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender-dev \
    libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Requirements install karein
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Project files copy karein
COPY . .

# Port expose karein (Cloud Run uses 8080)
EXPOSE 8080

# App start karein
CMD ["gunicorn", "app:app", "-w", "1", "--threads", "2", "-b", "0.0.0.0:8080"]
