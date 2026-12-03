
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["sh", "-c", "echo DB_URL_LENGTH=${#DB_URL}; case \"$DB_URL\" in jdbc:postgresql://*) echo DB_URL_FORMAT=CORRECT ;; *) echo DB_URL_FORMAT=INCORRECT ;; esac; exec java -jar app.jar"]