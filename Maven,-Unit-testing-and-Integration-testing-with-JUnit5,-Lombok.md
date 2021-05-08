Ressources are at the end of the page
# Maven

## Remarks
* Maven uses a "reactor" to handle dependencies between modules

## Maven phases
From [Maven Complete tutorial for beginners video](https://youtu.be/JhSBS2OpGdU) but some additionnal comments, these are the Maven build lifecycle phases:
1. **Validate** : verifies if pom.xml is valid or not
2. **Compile** : compiles the source code (including test). We obtain the `.class` files
3. **Test** : runs the units tests inside the project
4. **Package** : packages the compiled source code into an Artifact (`.war`, `.jar` etc.) (under the build tag of the super pom, we specify plugins where "each **plugin** is associated with a **goal** which is linked to a lifecycle phase")
5. **Integration-Test** : executes the Integration Tests
6. **Verify** : verifies the results of the Integration Tests
7. **Install** : installs the created package into our local repository (`~.m2/`)
8. **Deploy** : deploys created package to the Remote Repository.

From [Maven in 5 minutes](https://maven.apache.org/guides/getting-started/maven-in-five-minutes.html):
__Maven Phases__:

> Although hardly a comprehensive list, these are the most common default lifecycle phases executed.

* **validate** : validate the project is correct and all necessary information is available
* **compile** : compile the source code of the project
* **test** : test the compiled source code using a suitable unit testing framework. These tests should not require the code be packaged or deployed
* **package** : take the compiled code and package it in its distributable format, such as a JAR.
* **integration-test** : process and deploy the package if necessary into an environment where integration tests can be run
* **verify** : run any checks to verify the package is valid and meets quality criteria
* **install** : install the package into the local repository, for use as a dependency in other projects locally
* **deploy** : done in an integration or release environment, copies the final package to the remote repository for sharing with other developers and projects.
> There are two other Maven lifecycles of note beyond the default list above. They are

* **clean** : cleans up artifacts created by prior builds
* **site** : generates site documentation for this project

## Dependency mechanism
* https://maven.apache.org/guides/introduction/introduction-to-dependency-mechanism.html

## Difference between dependencies in DependencyManagement or not

## Difference between plugins in PluginManagement or not
All plugins are defined under the build tag `<build>` `</build>` in the pom.xml

## Profiles
"Profiles can be used to to create customized build configuration in our project" (from the tutorial). For instance, we can define a profile where we skip unit/component tests with `<maven.test.skip>true</maven.test.skip>`:

```xml
<profiles>
    <profile>
        <id> <!--profile_id!--> </id>
        <properties>
            <maven.test.skip>true</maven.test.skip>
        </properties>
    </profile>
<profiles>
```

Then we can just do `sudo mvn clean install -P<profile_id>` where we replace `<profile_id>` by the id we gave to the profile, for instance `skip-tests` if the id is `skip-tests`. `-P` stands for the profile option.

---
# Unit test and Integration test

We use JUnit5 for unit tests and with Dadrus JPA-unit for testing databases. We can also use Mockito

* Unit test: [Maven surefire plugin](http://maven.apache.org/surefire/maven-surefire-plugin/)
* Integration test : [Maven failsafe plugin](http://maven.apache.org/surefire/maven-failsafe-plugin/)

**Important:** Java files with `Test` at the end will be used for unit testing in the `test` phase of the lifecycle while files with `IT` at the end are for integration tests (`verify` phase, after `package`).

## Component/Unit testing : Dummy, Stubs, Fake, Mocks, Spy

Quick summary of what they are (based on Steve Hostettler blog posts, see [Dummy, Stubs, Fakes, Mocks, Spy](https://www.hostettler.net/2014/05/18/fakes-stubs-dummy-mocks-doubles-and-all-that.html)):
* Dummy : Objects only used to replace inputs/outputs for compilation. Not used for tests and should not change the behavior of the tests
* Stubs (Partial implementation) : Object covering a limited number of cases (borderline cases) replacing a real implementation used by the Component Under Test.
* Fake (Partial implementation) : Object covering many cases (and has some logic) replacing a real implementation used by the Component Under Test.
* Mock: *"is a partial implementation that enables asserting on the component interactions."* - Steve Hostettler
* Spy: *"is either a recorder for later use or a proxy on a real implementation that is used to override some specific behaviors."* - Steve Hostettler

In general, tests should not take too long to run and should be done regularly.

## JUnit 5
* [Introduction to JUnit5, JUnit5 modules](https://youtu.be/JnR2VoTw-sY) : JUnit Platform, JUnit Jupiter (programming model for writing the tests, tests annotations come from it, JUnit Vintage (for running JUnit 3 and 4 tests)
* [JUnit5 (youtube playlist)](https://www.youtube.com/watch?v=JnR2VoTw-sY&list=PL-KSt1w_h7Kl5v1PvxO9_7XQVh8vRFChs)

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
---

## Component test example with JUnit 5 and Lombok

* [Lombok installation for Maven](https://projectlombok.org/setup/maven)
* [Lombok annotations, @Data, @AllArgsConstructor etc.](https://projectlombok.org/features/all)

```Java
package domain.model;

import lombok.Data;
import lombok.AllArgsConstructor;
// https://projectlombok.org/features/all

// just a test for lombok and unit testing
@Data
@AllArgsConstructor // without this : empty constructor generated
public class Group {
    private Integer id;
}
```
```Java
package domain.model;

// Unit/Component testing using JUnit 5
// https://junit.org/junit5/docs/current/user-guide/#writing-tests
import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

// just a test for unit testing
public class GroupTest {
    private final Group group=new Group(1);

    @Test // if forget to put this : test not launched
    void testGetId(){
        assertEquals(1, group.getId() );
        //assertEquals(true, true);
    }

    @Test
    void testSetId(){
        group.setId(10);
        assertEquals(10, group.getId() );
        //assertEquals(true, true);
    }

    // fail the test to see -> Build failure
    /*
    @Test
    void testFailSetId(){
        group.setId(6);
        assertEquals(11, group.getId() );
        //assertEquals(true, true);
    }
    */
}
```
If you want to see the methods of the compiled `Group` class you can use `javap <nameofclass.class>` (e.g `javap group-service/target/classes/domain/model/Group.class`):

Output:
```
Compiled from "Group.java"
public class domain.model.Group {
  public java.lang.Integer getId();
  public void setId(java.lang.Integer);
  public boolean equals(java.lang.Object);
  protected boolean canEqual(java.lang.Object);
  public int hashCode();
  public java.lang.String toString();
  public domain.model.Group(java.lang.Integer);
}
```

## Additionnal commands

To only run the `<nameoftest>` unit/component test:
```bash
$ sudo mvn test -Dtest=<nameoftest>
```
with `<nameoftest>` being for example `GroupTest`. Wildcards also work, for instance `*Test` runs all the unit tests.

To ignore unit/component tests, we can use `-DskipTests` for example in `sudo mvn <lifecycle> -DskipTests` with for instance `<lifecycle>` being `package`.

We can also choose to run a specific integration test similarly to previously with unit/component tests by using `-Dit.tests` instead of `-Dtest`.

# Integration tests

We use restassured for integration tests (need containers running before the Maven verify phase).

# JAva COde COverage

You can go in `target/site/jacoco/index.html` to see coverage informations if not from sonarcloud


---
## Ressources
* [Maven in 5 minutes](https://maven.apache.org/guides/getting-started/maven-in-five-minutes.html)
* [Maven Complete tutorial for beginners video](https://youtu.be/JhSBS2OpGdU), [written version of the tutorial](https://programmingtechie.com/2020/12/05/complete-maven-tutorial/)
* [Maven exercises and introduction](https://github.com/PInfo-2020/Exercises/tree/master/maven)
* [JUnit5, Maven in IntelliJ IDEA](https://www.youtube.com/watch?v=JnR2VoTw-sY&list=PL-KSt1w_h7Kl5v1PvxO9_7XQVh8vRFChs), [youtube channel](https://www.youtube.com/c/SpringframeworkGuru/videos)
* [Unit testing and integration testing using Maven and JUnit, not JUnit 5](https://youtu.be/mrhhOqx4uzA)
* Blog posts : [Verification and Validation](https://www.hostettler.net/test/verification/validation/definition/2012/05/18/verification-validation-and-all-that.html), [Testing Levels](https://www.hostettler.net/unit%20tests/acceptance%20tests/tests%20levels/integration%20tests/verification/validation/2014/04/18/testing-levels.html), [Dummy, Stubs, Fakes, Mocks, Spy](https://www.hostettler.net/2014/05/18/fakes-stubs-dummy-mocks-doubles-and-all-that.html)
* [Lombok installation for Maven](https://projectlombok.org/setup/maven)
* [Lombok annotations, @Data, @AllArgsConstructor etc.](https://projectlombok.org/features/all)
* [Constructors with Lombok (in French)](http://www.jouvinio.net/wiki/index.php/Constructeurs_avec_Lombox)
* [Mockito](https://www.baeldung.com/mockito-series)

