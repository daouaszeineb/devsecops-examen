FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
# Le jar est construit avant par "mvn clean package"
COPY target/*.jar app.jar
RUN addgroup -S app && adduser -S app -G app
USER app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
