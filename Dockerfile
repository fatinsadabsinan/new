FROM maven:3.9-eclipse-temurin-17-alpine AS build
WORKDIR /app
COPY . .
RUN mvn -B -DskipTests clean package && \
    echo "=== JAR contents ===" && \
    jar tf target/management-0.0.1-SNAPSHOT.jar | grep "ManagementApplication" || echo "WARNING: ManagementApplication not found in JAR"

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/management-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
