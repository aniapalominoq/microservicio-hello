# ==========================================
# ETAPA 1: Compilación (Build Stage)
# ==========================================
FROM eclipse-temurin:21-jdk-alpine AS builder
WORKDIR /app

# Copiar configuración de Gradle y Wrapper
COPY gradle gradle
COPY gradlew .
COPY build.gradle .
COPY settings.gradle .

# Dar permisos de ejecución a Gradle Wrapper
RUN chmod +x gradlew

# Copiar el código fuente
COPY src src

# Compilar el JAR omitiendo los tests para acelerar el build
RUN ./gradlew bootJar -x test

# ==========================================
# ETAPA 2: Ejecución (Runtime Stage)
# ==========================================
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

# Crear usuario seguro sin privilegios de root
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

# Copiar únicamente el archivo JAR 4 en la etapa 1
COPY --from=builder /app/build/libs/*.jar app.jar

# Exponer el puerto por defecto de Spring Boot
EXPOSE 8080

# Comando para ejecutar la aplicación
ENTRYPOINT ["java", "-jar", "app.jar"]