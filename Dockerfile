FROM maven:3.10.2-eclipse-temurin-17-resolute AS build

WORKDIR /workspace

COPY pom.xml ./
COPY src ./src

RUN mvn -B -ntp -DskipTests package

FROM eclipse-temurin:17-jre-resolute

WORKDIR /app

COPY --from=build --chown=10001:10001 /workspace/target/*.jar /app/app.jar

USER 10001:10001

EXPOSE 8082

ENTRYPOINT ["java", "-jar", "/app/app.jar"]
