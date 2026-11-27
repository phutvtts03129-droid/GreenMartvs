# Bước 1: Dùng Maven + JDK 21 để build file .war
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Bước 2: Chạy file .war trên Tomcat 10.1 (JDK 21)
FROM tomcat:10.1-jdk21-temurin
# Xóa các app mặc định của Tomcat
RUN rm -rf /usr/local/tomcat/webapps/*
# Copy file .war vừa build vào làm ứng dụng gốc (ROOT.war)
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

# Mở cổng 8080 và chạy Tomcat
EXPOSE 8080
CMD ["catalina.sh", "run"]