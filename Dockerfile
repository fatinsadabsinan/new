FROM maven:3.9-eclipse-temurin-17-alpine AS build
WORKDIR /app
COPY . .
RUN echo "=== src layout ===" && find src -name "*.java" | head -5 && \
    echo "=== target before build ===" && ls target/ 2>/dev/null || echo "target empty" && \
    mvn -B -DskipTests clean package && \
    echo "=== classes after build ===" && find target/classes -name "*.class" 2>/dev/null | wc -l && \
    echo "=== JAR contents ===" && \
    jar tf target/management-0.0.1-SNAPSHOT.jar | grep "ManagementApplication" || echo "WARNING: not found"

FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/management-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
