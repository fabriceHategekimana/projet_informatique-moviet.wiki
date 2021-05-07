# Docker

## Useful commands

### Some basic commands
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
where we have a mapping of host port 10080 to TCP container port 8080 for the docker container named `group-service` that used the image `unige/group-service` built by Maven. In summary, we can see all the exposed ports of the docker containers, the name of the images, name of the containers, etc. `COMMAND` is something related to entrypoint, first process.

See all running docker containers and stopped docker containers
```bash
? docker ps -a
```

Kill a docker container (can also use stop instead of kill, [info about differences](https://superuser.com/questions/756999/whats-the-difference-between-docker-stop-and-docker-kill#:~:text=Basically%20yes%2C%20the%20difference%20is,period)
```bash
? docker kill <container_name>
```
Remove a docker container
```bash
? docker rm <container_name>
```
Restart stopped docker container
```bash
? docker start <container_name>
```

### Some other commands

To "enter" the docker container (interactive mode), (`-it` stands for interactive ("Keep STDIN open even if not attached") and tty ("Allocate a pseudo-TTY"))
```bash
? docker exec -it <container_name> bash
```
More informations in [the documentation](https://docs.docker.com/engine/reference/commandline/exec/). To exit, just tap `exit`

List docker images
```bash
? docker image ls
```
List docker networks:
```bash
? docker network ls
```
List docker volumes:
```bash
? docker volume ls
```
Show logs of a container
```bash
? docker logs <container_name>
```

To take a look at networks
```bash
? docker inspect <network_name>
```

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

To see the different layers of a docker image with how much they take in space we can use
```bash
? docker history <image_name>
```

See difference between what we modified in the container and the image
```bash
? docker diff <container_name>
```



## Networks
Networks in docker-compose are used to separate services communications.
* [Video in French](https://youtu.be/hxVxmh3MlD8)

# Resources
* [Stack overflow, difference between docker compose build and docker build](https://stackoverflow.com/questions/50230399/what-is-the-difference-between-docker-compose-build-and-docker-build)
## Youtube playlists/videos in English
* [Docker, Docker-compose by Fireship](https://www.youtube.com/watch?v=Gjnup-PuquQ&list=PL0vfts4VzfNjTHIOupS8u9cxTYtz5RPYU)
* [Docker-compose in 12 minutes](https://youtu.be/Qw9zlE3t8Ko)

## Youtube playlists/videos in French
* [Docker-compose playlist](https://youtu.be/hxVxmh3MlD8)
* [Docker playlist](https://www.youtube.com/watch?v=fdlZqRZXWOc&list=PLn6POgpklwWq0iz59-px2z-qjDdZKEvWd)