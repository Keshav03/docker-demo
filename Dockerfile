# 1. Start from a small, official Python base image
FROM python:3.12-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Copy only requirements first (better layer caching: this layer
#    only rebuilds when requirements.txt changes, not on every code edit)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Now copy the rest of the app code
COPY . .

# 5. Document which port the app listens on (informational)
EXPOSE 5000

# 6. Run as a non-root user (security best practice)
RUN useradd -m appuser
USER appuser

# 7. Command that runs when the container starts
CMD ["python", "app.py"]
