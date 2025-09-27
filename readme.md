# Wiremock server

## Objetivo 🎯

1. Crear un proyecto con WireMock (JAR o Docker)
2. Subirlo a GitHub
3. Desplegarlo gratis en Render
4. Compartir una URL pública con tu equipo (ej: https://mock-api.onrender.com)

## Pasos

### 1. Usar JAR directamente (más simple)

1. Crea una carpeta nueva:

```bash
mkdir wiremock-server && cd wiremock-server
```

2. Agrega el JAR de WireMock standalone:

    [Descarga](https://wiremock.org/docs/download-and-installation/#direct-download-1)

3. Estructura de carpetas:

```bash
wiremock-server/
├── Dockerfile
├── wiremock-standalone-3.13.1.jar
└── mappings/
    └── example.json
```

4. Crea un archivo de mock `mappings/example.json`:

```json
{
  "request": {
    "method": "GET",
    "url": "/hello"
  },
  "response": {
    "status": 200,
    "body": "Hola desde WireMock!",
    "headers": {
      "Content-Type": "text/plain"
    }
  }
}
```

5. Crea el `Dockerfile`:

```Dockerfile
FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY wiremock-standalone-3.13.1.jar wiremock.jar
COPY mappings/ /app/mappings/
EXPOSE 8080
CMD ["java", "-jar", "wiremock.jar", "--verbose"]
```

### 2. Subir a GitHub

1. Inicializa Git:
   
```bash
git init
git add .
git commit -m "WireMock server for mock API"
```

2. Crea un repo en GitHub y súbelo:

```bash
git remote add origin https://github.com/usuario/wiremock-server.git
git push -u origin main
```

### 3. Desplegar en Render

1. Ve a: [https://render.com/](https://render.com/)

2. Inicia sesión con tu cuenta (puede ser GitHub)

3. Click en **"New Web Service"**

4. Elige tu repo de GitHub (`wiremock-server`)

5. Configura:

    | Campo               | Valor                       |
    | ------------------- | --------------------------- |
    | **Environment**     | Docker                      |
    | **Name**            | `mock-api` o lo que quieras |
    | **Region**          | Lo que quieras              |
    | **Branch**          | `main`                      |
    | **Root Directory**  | (déjalo vacío)              |
    | **Dockerfile path** | `Dockerfile`                |
    | **Port**            | `8080`                      |

6. Haz click en **"Create Web Service"**

Render va a construir la imagen y desplegar tu API.
🟢 Una vez esté listo, verás una URL como: `https://mock-api.onrender.com`

### 4. Probar tu mock

Prueba la URL en tu navegador o con curl:

```bash
curl https://mock-api.onrender.com/hello
```

Deberías ver:

```bash
Hola desde WireMock!
```

🎉 ¡Listo! Ahora puedes consumir ese mock desde cualquier frontend.

### 5. Agregar más endpoints ➕

Solo agrega más archivos .json en mappings/, por ejemplo:

```json
{
  "request": {
    "method": "POST",
    "url": "/login"
  },
  "response": {
    "status": 200,
    "body": "{\"token\": \"abc123\"}",
    "headers": {
      "Content-Type": "application/json"
    }
  }
}
```

Subes los cambios a GitHub, y Render los reconstruye automáticamente.

## Bibliografía

- [https://wiremock.org/docs/standalone/java-jar/](https://wiremock.org/docs/standalone/java-jar/)