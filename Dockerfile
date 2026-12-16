# 1. 빌드 단계 (Gradle + Java 21)
FROM gradle:8.10-jdk21 AS builder
WORKDIR /app
COPY . .
RUN chmod +x ./gradlew
RUN ./gradlew clean bootJar --no-daemon

# 2. 실행 단계 (경량 Java 21 런타임)
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=builder /app/build/libs/*-SNAPSHOT.jar app.jar
EXPOSE 8090
ENTRYPOINT ["java", "-Xmx350m", "-Xms256m", "-Dserver.port=${PORT:8090}", "-jar", "app.jar"]
