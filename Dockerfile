FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

RUN jar tf target/*.jar | grep -E 'BOOT-INF/classes/application.properties|BOOT-INF/lib/postgresql-'

FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]
FROM eclipse-temurin:17-jre
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

RUN jar tf app.jar | grep -E 'BOOT-INF/classes/application.properties|BOOT-INF/lib/postgresql-'

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "app.jar"]