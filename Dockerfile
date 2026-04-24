# Use a lightweight Java server environment
FROM tomcat:9-jdk11-openjdk-slim

# Clear out default Tomcat apps to save memory
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your FineReport 'webroot' folder into the server
COPY ./webroot /usr/local/tomcat/webapps/webroot

# Expose the web port
EXPOSE 8080
CMD ["catalina.sh", "run"]