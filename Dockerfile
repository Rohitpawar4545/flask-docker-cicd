# Base image
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Copy requirements aur install karo
COPY requirements.txt requirements.txt
RUN pip install -r requirements.txt

# Copy project files
COPY . .

# Run the app
CMD ["python", "app.py"]
