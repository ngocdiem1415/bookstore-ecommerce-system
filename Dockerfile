FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
# Copy the packaged jar from the build stage/action
COPY target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
