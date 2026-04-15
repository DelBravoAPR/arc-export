# Arc Export Dockerized 🚀

Este proyecto permite exportar tus pestañas fijadas (pinned tabs) de **Arc Browser** a un archivo HTML de marcadores estándar, utilizando Docker para evitar configuraciones locales de Python.

Ideal para migrar tus datos de Arc a cualquier otro navegador de forma rápida y limpia.

## 🛠 Requisitos

- **Docker** y **Docker Compose** instalados.
- Estar en **macOS** (ya que es donde reside el archivo de configuración de Arc).

## 📂 Estructura del Proyecto

Crea una carpeta para el proyecto y coloca los siguientes archivos:

1. `Dockerfile`
2. `docker-compose.yml`
3. `README.md` (este archivo)

## 🚀 Guía de Uso

### 1. Preparar el entorno
Asegúrate de tener cerradas las pestañas que no quieras exportar en Arc (aunque el script solo toma las *pinned tabs*).

### 2. Construir la imagen
Desde la terminal, dentro de la carpeta del proyecto, ejecuta:
```bash
docker compose build
```

3. Ejecutar el exportador
Corre el contenedor para generar tu archivo de marcadores:

```Bash
docker compose up
```

4. Resultado
Una vez finalizado, verás un archivo llamado arc_export.html en la carpeta actual.

5. Importar en otro navegador
Abre tu nuevo navegador (Brave, Firefox, Chrome, etc.).

Ve a Configuración > Marcadores > Importar marcadores.

Selecciona Archivo HTML y elige el archivo arc_export.html generado.

⚙️ ¿Cómo funciona?
El archivo docker-compose.yml realiza dos montajes clave:

Entrada: Monta tu archivo StorableSidebar.json de Arc (ubicado en ~/Library/Application Support/Arc/) dentro del contenedor en modo lectura.

Salida: Monta la carpeta actual para que el archivo HTML generado aparezca mágicamente en tu host.

🛡️ Notas de Seguridad
El montaje del archivo de Arc es de solo lectura (:ro), por lo que no hay riesgo de que el script modifique tus datos originales.

Si Docker solicita permisos para acceder a la carpeta de "Application Support", deberás concederlos para que el contenedor pueda leer el archivo de configuración.