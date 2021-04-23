# Docker

## Useful commands

Docker images are built by Maven for our microservices.

Run a docker container where we map some host port to docker container port `10080:8080`
```bash
? docker run -p 10080:8080 --name=<container_name> <image_name>
```

See all running docker containers
```bash
? docker ps
```

For instance, we can see
```
CONTAINER ID   IMAGE                 COMMAND                  CREATED          STATUS          PORTS                     NAMES
eb3ccd6ed514   unige/group-service   "/bin/sh -c 'java -D…"   25 seconds ago   Up 23 seconds   0.0.0.0:10080->8080/tcp   group-service
```
where we have a mapping of host port 10080 to TCP container port 8080 for the docker container named `group-service` that used the image `unige/group-service` built by Maven.

See all running docker containers and stopped docker containers
```bash
? docker ps -a
```

Kill a docker container
```bash
? docker kill <container_name>
```
Remove a docker container
```bash
? docker rm <container_name>
```

List docker networks:
```bash
? docker network ls
```

To take a look at networks
```bash
? docker inspect <network_name>
```

To "enter" the docker container
```bash
? docker exec -it <container_name> bash
```
More informations in [the documentation](https://docs.docker.com/engine/reference/commandline/exec/). To exit, just tap `exit`

# Docker-compose
Docker-compose file is here to specify how to build images and run docker containers. We can either use existing images, build new images, pull images from docker-hub.

## Useful commands
Build and run docker containers
```bash
? docker-compose up
```
And if we want for a particular docker-compose file in detach mode.
```bash
? docker-compose -f <docker-compose-yml-file> up -d
```

For example:
```bash
? docker-compose -f docker-compose-microservices.yml up -d
```

Stop and remove docker containers
```bash
? docker-compose down
```
And if we want for a particular docker-compose file
```bash
? docker-compose -f <docker-compose-yml-file> down
```

For example:
```bash
? docker-compose -f docker-compose-microservices.yml down
```

## Networks
Networks in docker-compose are used to separate services communications.
* [Video in French](https://youtu.be/hxVxmh3MlD8)

# Resources
## Youtube playlists/videos in English
* [Docker, Docker-compose by Fireship](https://www.youtube.com/watch?v=Gjnup-PuquQ&list=PL0vfts4VzfNjTHIOupS8u9cxTYtz5RPYU)
* [Docker-compose in 12 minutes](https://youtu.be/Qw9zlE3t8Ko)

## Youtube playlists/videos in French
* [Docker-compose playlist](https://youtu.be/hxVxmh3MlD8)
* [Docker playlist](https://www.youtube.com/watch?v=fdlZqRZXWOc&list=PLn6POgpklwWq0iz59-px2z-qjDdZKEvWd)