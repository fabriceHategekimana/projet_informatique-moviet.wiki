# INTRO
Here, we'll take a dive in every files of the API Gateway, and it's Docker-compose, We'll start by te API gateway, then end with the Docker-compose.

# API GATEWAY
### pom.xml:

It is not necessarry to know every single line of this file, but the more importent stuff is that it contain all the informations for Maven to build the project such as:
- informatios about it's parent (line 6-10). This allow s to get inheritences from the parent such as dependencies, plugins...

- informations about its name, ID (line 12, 13)

- You can see that at the line 18 "jacoco.skip" set to True, jacoco is a code coverage plugin for maven, we don't need it in this micro-service

- We use fabric8 here to build and manages the docker images from the pom.xml 

- At the line 57, you can see specified the target directory, and build name, in the form of variables
## content of src/main/docker:
This is the Source directory, you can find in there the source code that maven will accesses to build the project. In a java micro service, there would be a directory named "src/test/java" where the source code for the tests would be written, but since this micro service is written and tested by another company, there no need for further testing so we do not have a test directory.

### config-kong&#46;sh:
This is the file where Kong is configured, Kong will be our API gateway, It's role is to redirect the HTTP requests from the front end to the appropriate micro-service, and redirect the response from the micro-service to the front end, you can see 2 parts, first I create the micro-services within Kong, then I create the routes to get to this micro-services, (For now, it' empty, since we have no consensus for the URIs and ports  of our micro-services ). Later, in this file, will be included the plugins such as an IAM (We will use Keycloak)

### docker-entrypoint&#46;sh:
This file will configure how the docker container will behave, it will set up everything for the docker container to run properly

### Dockerfile:
This contain everything we need to create a docker image (here, there is download the image from dockerhub, add it's description, install some packages, copy the entrypoint to the root, remove windows endline characters if any, change its permissions, copy the config-kong in tmp, run it, change it's permissions)

### nginx-custom-static-sso.template
This file serve to add a signature for every response to the front end by Kong (not needed for now)

## content of the "target" dirrectory
This is the build directory, Maven will take the code in the source directory, and build the project in the target directory.


# DOCKER-COMPOSE
A docker-compose is a file used to run applications with multiples services, here, Kong relies on a database, in this file you can see both of our services + an initialisation service, namely: kong-database, and api-gateway, and api-gateway-init. 

In all of our services, you can see a structure: first, informations about the name of the docker container, image etc, then the network they are in, after, you can see the environment variables, then a healthcheck (command that will be sent periodicaly to see if the container is healthy, for more info see [this link](https://docs.docker.com/engine/reference/builder/#healthcheck)), After, you can see the volumes used by this containers(volumes are a way to share data between containers), and finally, some self explaining parameters, such as the pollicy restart: on-failure, that mean that the container will only restart on failure. On the other services, you can see a bunch of ports that the container will run on, and some dependencies, 

The more important stuff is the "command" policy, which define the behavior of the docker container. 
This will define the command that the docker container will execute.