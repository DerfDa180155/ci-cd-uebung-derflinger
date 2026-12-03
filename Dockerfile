# Build the JAR with Maven and Java 17, including unit tests.
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

COPY pom.xml .
COPY src/ src/
RUN mvn --batch-mode --no-transfer-progress package

# The runtime image only needs a JRE and the built JAR.
FROM eclipse-temurin:17-jre AS runtime
WORKDIR /app

COPY --from=build /app/target/ci-cd-uebung-1.0.0.jar /app/app.jar

USER 10001:10001
ENTRYPOINT ["java", "-cp", "/app/app.jar", "com.example.cicd.App"]
