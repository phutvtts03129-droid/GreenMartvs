# Bước 1: Dùng Maven + JDK 21 để build file .war (bỏ "clean" để bớt tải plugin, có retry)
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn package -DskipTests -Dmaven.wagon.http.retryHandler.count=5 || (sleep 5 && mvn package -DskipTests -Dmaven.wagon.http.retryHandler.count=5)

# Bước 2: Chạy file .war trên Tomcat 10.1 (JDK 21)
FROM tomcat:10.1-jdk21-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Giới hạn bộ nhớ JVM cho gói 512 MB RAM và chạy Tomcat
ENV JAVA_OPTS="-Xms128m -Xmx300m"
EXPOSE 8080
CMD ["catalina.sh", "run"]
