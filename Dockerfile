# Dockerfile
FROM python:3-slim

WORKDIR /app

# Descargamos el script directamente para no depender de clonar el repo
ADD https://raw.githubusercontent.com/ivnvxd/arc-export/main/main.py .

# El script no tiene dependencias externas (solo standard lib), 
# así que no necesitamos pip install.

ENTRYPOINT ["python", "main.py"]