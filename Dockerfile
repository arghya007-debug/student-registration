
# Build the application using Maven and Java 25
FROM maven:3.10.2-eclipse-temurin-25 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Run the application using Tomcat 11
FROM tomcat:11.0.29-jre25-temurin

COPY --from=build /app/target/student-registration.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080