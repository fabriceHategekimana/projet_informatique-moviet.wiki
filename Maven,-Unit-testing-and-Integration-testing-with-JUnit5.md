# Maven

## Ressources
* [Maven in 5 minutes](https://maven.apache.org/guides/getting-started/maven-in-five-minutes.html)
* [JUnit5, Maven in IntelliJ IDEA](https://www.youtube.com/c/SpringframeworkGuru/videos)
* [Unit testing and integration testing using Maven and JUnit, not JUnit 5](https://youtu.be/mrhhOqx4uzA)

# Unit test and Integration test
* Unit test: [Maven surefire plugin](http://maven.apache.org/surefire/maven-surefire-plugin/)
* Integration test : [Maven failsafe plugin](http://maven.apache.org/surefire/maven-failsafe-plugin/)

Java files with `Test` at the end will be used for unit testing in the `test` phase of the lifecycle while files with `IT` at the end are for integration tests (`verify` phase, after `package`).

## JUnit 5
* [Introduction to JUnit5, JUnit5 modules](https://youtu.be/JnR2VoTw-sY) : JUnit Platform, JUnit Jupiter (programming model for writing the tests, tests annotations come from it, JUnit Vintage (for running JUnit 3 and 4 tests)

* [Maven surefire plugin JUnit 5 dependency](http://maven.apache.org/surefire/maven-surefire-plugin/examples/junit-platform.html)
* [User guide](https://junit.org/junit5/docs/current/user-guide/)

### JUnit 5 annotations

| annotation     | description       |
|----------------|------------------|
| **@Test** | **Marks a method as a test method**           |
| **@ParametrizedTest**  | **Marks method as a parameterized test**  |
| **@RepeatedTest**  | **Repeat test N times**     |
| @TestFactory  | Test Factory method for dynamic tests |
| @TestInstance  | Used to configure test instance lifecycle |
| **@TestTemplate**  | **Creates template to be used by multiple test cases** |
| **@DisplayName**  | **Human friendly name for test** |
| @BeforeEach  | Method to run before **each** test case |
| @AfterEach  | Method to run after **each** test case |
| @BeforeAll  | Need to be for **static method** to run **before all** test cases in current class |
| @AfterAll  | Need to be for **static method** to run **after all** test cases in current class |
| @Nested  | Creates a nested test class |
| @Tag  | Declare "Tags" for filtering tests |
| @Disabled  | Disable test (method) or test class  |
| @ExtendWith  | Used to register extensions (Mockito ?) |


From [Introduction to JUnit 5](https://youtu.be/JnR2VoTw-sY). Need to learn more about each annotations to understand better and the JUnit Test Lifecycle.

Examples:
* [Unit test from microservices example](https://github.com/crystalzenchi/microservices/blob/master/counterparty-service/src/test/java/domain/service/CounterpartyServiceImplTest.java)
