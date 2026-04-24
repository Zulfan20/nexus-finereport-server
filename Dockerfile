# Use the FULL Java 11 environment instead of the 'slim' version
FROM tomcat:9-jdk11

# Install standard Linux font libraries so FineReport charts can render
RUN apt-get update && apt-get install -y fontconfig libfreetype6 && rm -rf /var/lib/apt/lists/*

# Clear out default Tomcat apps to save memory
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your FineReport 'webroot' folder into the server
COPY ./webroot /usr/local/tomcat/webapps/webroot

# Expose the web port
EXPOSE 8080
CMD ["catalina.sh", "run"]