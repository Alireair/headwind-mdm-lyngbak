# Headwind MDM Community - Lyngbak adaptation of the official hmdm-docker 0.1.9 image
# (HMDM 5.41.1 Community "os" WAR, Tomcat 9, JDK 11).
# Lyngbak always routes public HTTP(S) traffic to container port 5000 and
# terminates TLS at its edge, so Tomcat listens on 5000 over plain HTTP and
# HMDM is configured with PROTOCOL=https for generated URLs / QR codes.
FROM headwindmdm/hmdm:0.1.9

# Placeholder self-signed cert material so the stock entrypoint's HTTPS setup
# step completes without Let's Encrypt / certbot. Real TLS is provided by Lyngbak.
RUN mkdir -p /cert \
 && openssl req -x509 -newkey rsa:2048 -nodes -days 3650 \
      -subj "/CN=localhost" -keyout /cert/privkey.pem -out /cert/cert.pem \
 && cp /cert/cert.pem /cert/fullchain.pem

# HTTP connector on 5000 (was 8080), 8443 TLS connector disabled, RemoteIpValve
# added so Tomcat sees the X-Forwarded-Proto=https from Lyngbak's proxy.
COPY tomcat-server.xml /usr/local/tomcat/conf/server.xml

COPY entrypoint-guard.sh /usr/local/bin/entrypoint-guard.sh
RUN chmod +x /usr/local/bin/entrypoint-guard.sh

ENV HTTPS_LETSENCRYPT=false \
    HTTPS_CERT_PATH=/cert \
    PROTOCOL=https \
    INSTALL_LANGUAGE=en

EXPOSE 5000 31000

ENTRYPOINT ["/usr/local/bin/entrypoint-guard.sh"]
