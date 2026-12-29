# Étape 1 : Compiler et packager avec Maven + Java 17
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package -DskipTests

# Étape 2 : Image finale légère avec uniquement Java 17 (JRE)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app
COPY --from=build /app/target/mini-devops-app-1.0.0.jar app.jar
ENTRYPOINT ["java", "-jar", "app.jar"]