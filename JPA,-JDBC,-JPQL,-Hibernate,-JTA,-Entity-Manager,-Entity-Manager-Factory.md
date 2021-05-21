# Container vs Application Managed EntityManager
Container managed entity manager are injected using the `@PersistenceContext`. The container will take care of creating a new entity manager for each thread and close it automatically etc. while in application managed EntityManager, we need to specify ourselves when to close the entity manager, create entity manager from the entity manager factory etc.

**Note:** Careful to not forget `@Transactional`, see [this web page](https://www.baeldung.com/jpa-hibernate-persistence-context). Otherwise we get *TransactionRequiredException*.

# Resources
## Websites in French
* [Criteria queries](https://www.initgrep.com/posts/java/jpa/select-values-in-criteria-queries)
* [Hibernate documentation, Many to many for example](https://docs.jboss.org/hibernate/orm/5.4/userguide/html_single/Hibernate_User_Guide.html#associations-many-to-many)
* [Koor.fr Introduction to JPA (uses Application Managed EntityManager)](https://koor.fr/Java/TutorialJEE/jee_jpa_introduction.wp)
## Websites in English
* [Stack overflow, Persistence unit vs JTA](https://stackoverflow.com/questions/1962525/persistence-unit-as-resource-local-or-jta)
* [JPA transaction management](https://fullstackfront.com/2019/03/31/jpa-transaction-management.html)
* [JPA Hibernate Persistence context](https://www.baeldung.com/jpa-hibernate-persistence-context)
* [Hibernate entity manager (and Container vs Application Managed EntityManager)](https://www.baeldung.com/hibernate-entitymanager)
* [Container vs application managed entity manager](https://www.byteslounge.com/tutorials/container-vs-application-managed-entitymanager)
* [Persistence context type, transaction vs extended](https://www.byteslounge.com/tutorials/jpa-extended-persistence-context)