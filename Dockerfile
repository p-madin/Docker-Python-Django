# Stage 1: Base build stage
FROM python:3.13-slim
 
# Create the app directory
RUN mkdir /app
 
# Set the working directory
WORKDIR /app
 
# Set environment variables to optimize Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1 
 
# Upgrade pip and install dependencies
RUN pip install --upgrade pip 
 
# Copy the requirements file first (better caching)
COPY requirements.txt /app/
 
# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt
RUN django-admin startproject app .
 
# Stage 2: Production stage
 
RUN useradd -m -r appuser && \
   chown -R appuser /app
 
# Set the working directory
WORKDIR /app
 
# Set environment variables to optimize Python
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1 

# Expose the application port
EXPOSE 8000 
 
ENTRYPOINT ["/app/init.sh"]
#ENTRYPOINT ["tail", "-f", "/dev/null"]