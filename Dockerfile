
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
ENTRYPOINT ["sh", "-c", "for v in DB_URL DB_USERNAME DB_PASSWORD JWT_SECRET; do if [ -n \"$(printenv \"$v\")\" ]; then echo \"$v is PRESENT\"; else echo \"$v is MISSING\"; fi; done; exec java -jar app.jar"]