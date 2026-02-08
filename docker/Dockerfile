FROM tomcat:9.0-jdk11-temurin

# Where you will place assets locally (not committed)
# - identityiq.war
# - mysql connector jar
COPY assets/identityiq.war /usr/local/tomcat/webapps/identityiq.war
COPY assets/*.jar /usr/local/tomcat/lib/

# Entrypoint to copy mounted config into webapp before starting
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]