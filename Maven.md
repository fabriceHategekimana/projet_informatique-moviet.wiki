# Maven

* Unit test: [Maven surefire plugin](http://maven.apache.org/surefire/maven-surefire-plugin/)
* Integration test : [Maven failsafe plugin](http://maven.apache.org/surefire/maven-failsafe-plugin/)

Java files with `Test` at the end will be used for unit testing in the `test` phase of the lifecycle while files with `IT` at the end are for integration tests (`verify` phase, after `package`).

## JUnit 5
* [Introduction to JUnit5 : JUnit Platform, JUnit Jupiter, JUnit Vintage](https://youtu.be/JnR2VoTw-sY)
* [Maven surefire plugin JUnit 5 dependency](http://maven.apache.org/surefire/maven-surefire-plugin/examples/junit-platform.html)
* [User guide](https://junit.org/junit5/docs/current/user-guide/)

Examples:
* [Unit test from microservices example](https://github.com/crystalzenchi/microservices/blob/master/counterparty-service/src/test/java/domain/service/CounterpartyServiceImplTest.java)

## Ressources
* [JUnit5, Maven in IntelliJ IDEA](https://www.youtube.com/c/SpringframeworkGuru/videos)
* [Unit testing and integration testing using Maven and JUnit, not JUnit 5](https://youtu.be/mrhhOqx4uzA)