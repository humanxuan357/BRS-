FROM eclipse-temurin:17-jre
WORKDIR /app
RUN useradd --system --uid 10001 bsr
COPY --chown=bsr:bsr app.jar /app/app.jar
ENV TZ=Asia/Shanghai
USER bsr
EXPOSE 8080
ENTRYPOINT ["java","-Duser.timezone=Asia/Shanghai","-XX:MaxRAMPercentage=60","-jar","/app/app.jar"]
