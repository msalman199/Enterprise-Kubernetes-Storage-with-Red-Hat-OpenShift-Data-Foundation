FROM python:3.9-slim

WORKDIR /app

# Install required packages
RUN pip install flask boto3

# Copy application code
COPY s3-app.py .

# Expose port
EXPOSE 8080

# Run the application
CMD ["python", "s3-app.py"]
