# Headwind MDM Community on Lyngbak

Community edition of [Headwind MDM](https://h-mdm.com) (HMDM 5.41.1 "os" WAR,
Tomcat 9, PostgreSQL 12) packaged as a Lyngbak Docker Compose stack.

Based on the official `h-mdm/hmdm-docker` 0.1.9 image and compose file, with
these changes for Lyngbak:

- No certbot service. Lyngbak terminates TLS and provides auto-renewed HTTPS.
- Tomcat's HTTP connector listens on port `5000` (Lyngbak ingress), with a
  `RemoteIpValve` that honors `X-Forwarded-Proto: https`. HMDM is still
  configured with `PROTOCOL=https`, so generated panel/device URLs use HTTPS.
- `BASE_DOMAIN` must be set to the app's Lyngbak public hostname before the
  first Headwind MDM initialization. The container waits until it is set.
- Named volumes for Tomcat work, config, webapps and the PostgreSQL data dir.
- Built-in ActiveMQ MQTT push broker listens on container port `31000`.

Services: `hmdm` (public web panel + device API + MQTT broker on 31000) and
`postgresql` (private, port 5432).

Environment variables (set in Lyngbak):
`SQL_PASS`, `ADMIN_EMAIL`, `SHARED_SECRET`, `BASE_DOMAIN` (optional defaults:
`SQL_USER=hmdm`, `SQL_BASE=hmdm`).
