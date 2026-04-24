# Use the full Java 11 environment
FROM tomcat:9-jdk11

# Install comprehensive headless rendering libraries
RUN apt-get update && apt-get install -y \
    fontconfig \
    libfreetype6 \
    libxrender1 \
    libxtst6 \
    libxi6 \
    && rm -rf /var/lib/apt/lists/*

# CRITICAL: Force headless mode and strictly limit RAM to survive Render's 512MB limit
ENV JAVA_OPTS="-Djava.awt.headless=true -Xms256m -Xmx400m -XX:MaxMetaspaceSize=128m"

# Clear out default Tomcat apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your FineReport 'webroot' folder
COPY ./webroot /usr/local/tomcat/webapps/webroot

# Expose the web port
EXPOSE 8080
CMD ["catalina.sh", "run"]