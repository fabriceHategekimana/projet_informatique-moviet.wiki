# REST API
## Tutorials
* [Written Tutorial on REST APIs](https://www.restapitutorial.com)
* [RESTful services, tutorialspoint](https://www.tutorialspoint.com/restful/index.htm)
* [IT tests with Rest-Assured](https://www.baeldung.com/rest-assured-tutorial)
* [JAX-RS (old video playlist tutorial)](https://www.youtube.com/watch?v=xkKcdK1u95s&list=PLqq-6Pq4lTTZh5U8RbdXq0WaYvZBz2rbn)

# HTTP
## HTTP status codes
* https://www.restapitutorial.com/httpstatuscodes.html
* For Java WS RS : https://docs.oracle.com/javaee/7/api/javax/ws/rs/core/Response.Status.html
[Example from stackoverflow](https://stackoverflow.com/questions/4687271/jax-rs-how-to-return-json-and-http-status-code-together):
```java
@GET
@Path("retrieve/{uuid}")
public Response retrieveSomething(@PathParam("uuid") String uuid) {
    if(uuid == null || uuid.trim().length() == 0) {
        return Response.serverError().entity("UUID cannot be blank").build();
    }
    Entity entity = service.getById(uuid);
    if(entity == null) {
        return Response.status(Response.Status.NOT_FOUND).entity("Entity not found for UUID: " + uuid).build();
    }
    String json = //convert entity to json
    return Response.ok(json, MediaType.APPLICATION_JSON).build();
}
```