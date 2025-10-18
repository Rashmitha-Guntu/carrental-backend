# Stage: Run the Spring Boot app
# Use Java 21 runtime to match compiled JAR
FROM eclipse-temurin:21-jdk

# Set working directory
WORKDIR /app

# Copy the locally built jar from target folder
COPY target/*.jar app.jar

# Expose backend port
EXPOSE 8080

# Run Spring Boot application
ENTRYPOINT ["java","-jar","app.jar"]

