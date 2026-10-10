FROM gradle:8.10.2-jdk23 AS builder
WORKDIR /app
COPY . .
RUN ./gradlew build --no-daemon -x test

FROM amazoncorretto:23
WORKDIR /app

COPY --from=builder /app/build/libs/*SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
