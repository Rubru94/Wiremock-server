FROM eclipse-temurin:17-jdk
WORKDIR /app
COPY wiremock-standalone-3.13.1.jar wiremock.jar
COPY mappings/ /app/mappings/
EXPOSE 8080
CMD ["java", "-jar", "wiremock.jar", "--verbose"]
