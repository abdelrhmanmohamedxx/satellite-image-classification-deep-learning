# Start with a lightweight Python 3.11 image.
FROM python:3.11-slim

# Set the container's working directory and project mount point.
WORKDIR /app

# Store TFDS downloads in the mounted project data directory.
ENV TFDS_DATA_DIR=/app/data

# Copy only the dependency list into the image.
COPY requirements.txt /app/requirements.txt

# Install the pinned Python packages without retaining the pip download cache.
RUN pip install --no-cache-dir -r /app/requirements.txt

# Document the port used by JupyterLab.
EXPOSE 8888

# Start JupyterLab on all container interfaces with its default token authentication.
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--ServerApp.root_dir=/app"]
