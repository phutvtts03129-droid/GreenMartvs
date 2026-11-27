# ==============================================================================
# Dockerfile chạy ứng dụng Java Web (.war) đã build sẵn trên Apache Tomcat 10.1
# Phù hợp cho Render.com (gói 512 MB RAM) để tránh lỗi 429 khi tải Maven trên cloud
# ==============================================================================

FROM tomcat:10.1-jdk21-temurin

# Thiết lập múi giờ và bảng mã UTF-8 cho ứng dụng
ENV TZ=Asia/Ho_Chi_Minh
ENV LANG=C.UTF-8
ENV LC_ALL=C.UTF-8

# Giới hạn bộ nhớ heap của JVM để tránh tràn RAM (OOM) trên gói 512 MB RAM
ENV JAVA_OPTS="-Xms128m -Xmx300m -Duser.timezone=Asia/Ho_Chi_Minh"

# Xóa các ứng dụng mặc định (manager, host-manager, docs, examples, ROOT)
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy file .war đã build từ máy local vào làm ứng dụng gốc (ROOT.war)
COPY target/Restauren-0.0.1-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# Cổng mặc định của Tomcat trong container
EXPOSE 8080

# Khởi động Tomcat ở chế độ foreground để giữ container luôn chạy
CMD ["catalina.sh", "run"]