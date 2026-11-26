FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY pom.xml .
RUN mvn -B dependency:go-offline
COPY src src
RUN mvn -B package
FROM eclipse-temurin:17-jre
WORKDIR /app
RUN useradd --system --uid 10001 bsr
COPY --from=build /build/target/bsr-system-1.0.0.jar app.jar
USER bsr
EXPOSE 8080
ENTRYPOINT ["java","-XX:MaxRAMPercentage=70","-jar","app.jar"]
