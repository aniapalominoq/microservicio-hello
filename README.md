# 🌸 Microservicio Hello (Spring Boot + Docker)


Este es un proyecto educativo de ejemplo que implementa un microservicio web básico utilizando **Spring Boot**, **Java 21** y **Gradle**. La aplicación expone un endpoint REST que devuelve un saludo personalizado y está completamente contenedorizada mediante **Docker**.


---
## 🚀 Arquitectura y Flujo de Trabajo

El flujo de ejecución de la aplicación sigue la siguiente secuencia local:

## 📁 Estructura del Proyecto

```text
microservicio-hello/
├── .github/
├── gradle/
├── src/
│   ├── main/
│   │   ├── java/com/melaniapq/microservicio_hello/
│   │   │   ├── controller/
│   │   │   │   └── HelloController.java
│   │   │   └── MicroservicioHelloApplication.java
│   │   └── resources/
│   │       ├── static/css/style.css
│   │       └── templates/hello.html
├── build.gradle
├── Dockerfile
├── gradlew
└── README.md
```


## 🛠️ Tecnologías Utilizadas

* **Java 21** (Runtime y SDK)
* **Spring Boot 3.x** (Framework web)
* **Gradle** (Gestor de dependencias y construcción)
* **Docker** (Contenedorización)
* **Eclipse Temurin Alpine** (Imagen base ligera para Docker)

---

## 💻 Desarrollo Local

### Prerrequisitos
* Java 21 instalado localmente.
* Docker Desktop instalado y corriendo.

### Compilar y ejecutar localmente sin Docker
Si deseas probar el código fuente directamente en tu entorno de desarrollo, ejecuta en tu terminal:

```bash
./gradlew bootRun
```
Luego, abre en tu navegador: `http://localhost:8080/hello`

---

## 🐳 Despliegue con Docker

El proyecto utiliza una estrategia de **construcción en múltiples etapas (Multi-stage build)** en su `Dockerfile` para mantener la imagen final optimizada, segura y con un tamaño reducido (~93.4 MB comprimida).

### 1. Construir la Imagen Localmente
Desde la raíz del proyecto, ejecuta el comando para compilar el código y generar la imagen:

```bash
docker build -t melaniapq1/microservicio-hello:1.0.0 .
```

Crea un alias para marcarla como la versión más reciente (`latest`):
```bash
docker tag melaniapq1/microservicio-hello:1.0.0 melaniapq1/microservicio-hello:latest
```

### 2. Publicar en Docker Hub
Para subir las imágenes a tu repositorio público de Docker Hub, autentícate y realiza el push de ambas etiquetas:

```bash
docker login -u melaniapq1
docker push melaniapq1/microservicio-hello:1.0.0
docker push melaniapq1/microservicio-hello:latest
```

### 3. Descargar y Ejecutar desde Docker Hub
Cualquier usuario puede descargar y arrancar este contenedor directamente desde internet. 

> **Nota sobre puertos:** Si tu puerto local `8080` ya está ocupado por tu entorno de desarrollo, puedes mapear el contenedor al puerto `8081` de tu máquina física.

**Comando de ejecución:**
```bash
# Limpiar instancias previas si existen
docker rm -f melania-app

# Ejecutar el nuevo contenedor apuntando a Docker Hub
docker run -d -p 8080:8080 --name melania-app melaniapq1/microservicio-hello:latest
```

### 4. Verificar el Funcionamiento
Una vez que el contenedor esté corriendo en segundo plano, valida el endpoint ingresando desde tu navegador web a:

👉 **`http://localhost:8080/hello`**

---

## 🛑 Comandos Útiles de Administración

* **Ver estado del contenedor:** `docker ps`
* **Ver logs/salida de la aplicación:** `docker logs melania-app`
* **Detener el contenedor:** `docker stop melania-app`
* **Iniciar el contenedor detenido:** `docker start melania-app`
* **Eliminar el contenedor:** `docker rm -f melania-app`

---
Generado como parte del proyecto de gestión de infraestructura para DevOps.