# INTRO
Here, we'll take a dive in every files of the API Gateway, and it's Docker-compose, We'll start by te API gateway, then end with the Docker-compose.

# API GATEWAY
### pom.xml:
It contains: 
- informatios about it's parent (line 6-10). This allow s to get inheritences from the parent such as dependencies, plugins...

- informations about its name, ID (line 12, 13)

- You can see that at the line 18 "jacoco.skip" set to True, jacoco is a code coverage plugin for maven, we don't need it in this micro-service

- We use fabric8 here to build and manages the docker images from the pom.xml 

- At the line 57, you can see specified the target directory, and build name, in the form of variables
## content of src/main/docker:

### config-kong&#46;sh:
This is the file where Kong is configured, Kong will be our API gateway, It's role is to redirect the HTTP requests from the front end to the appropriate micro-service, and redirect the response from the micro-service to the front end, you can see 2 parts, first I create the micro-services within Kong, then I create the routes to get to this micro-services, You might see a 3rd bloc of code that allow us to make an authentication.

### docker-entrypoint&#46;sh:
This file will configure how the docker container will behave, it will set up everything for the docker container to run properly

### Dockerfile:
This contain everything we need to create a docker image (here, we download the image from dockerhub, install some packages (dos2linux remove some hidden caracters created by window since the image run on a linux), copy the entrypoint to the root, remove windows hidden characters if any, change its permissions, copy the config-kong in tmp, run it, change it's permissions)

### nginx-custom-static-sso.template
helps us with the authentication with a SSO protocol



# DOCKER-COMPOSE
A docker-compose is a file used to run applications with multiples services, here, Kong relies on a database, in this file you can see both of our services + an initialisation service, namely: kong-database, and api-gateway, and api-gateway-init. 

In all of our services, you can see a structure: first, informations about the name of the docker container, image etc, then the network they are in, after, you can see the environment variables, then a healthcheck (command that will be sent periodicaly to see if the container is healthy, for more info see [this link](https://docs.docker.com/engine/reference/builder/#healthcheck)), After, you can see the volumes used by this containers(volumes are a way to persist data), and finally, some self explaining parameters, such as the pollicy restart: on-failure, that mean that the container will only restart on failure. On the other services, you can see a bunch of ports that the container will run on, and some dependencies, 

The more important stuff is the "command" policy, which define the behavior of the docker container. 
This will define the command that the docker container will execute.