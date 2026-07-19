# netstat
A simple tool for returning server status via GET requests

Features:
- [x] /uptime - system uptime in seconds

> [!NOTE]
> I only add functionality when I need it for a project, \
> so don't expect frequent updates

## Deploy
You can deploy this project by executing the `start.sh` script. \
This downloads the latest build and starts it via docker compose.

## Build
You can build this project using **maven** by executing:
```bash
mvn package
```

and run it with:
```bash
java -jar netstat-{VERSION}.jar
```
