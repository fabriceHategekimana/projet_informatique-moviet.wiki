## What are microservices
* https://youtu.be/PY9xSykods4

## Architecture:

434 directories, 1262 files

../microservices/  
├── api-gateway  
│   ├── **pom.xml**  
│   ├── src  
│   │   └── main  
│   │       └── docker  
│   │           ├── config-kong.sh  
│   │           ├── docker-entrypoint.sh  
│   │           ├── Dockerfile  
│   │           ├── keycloak_rsa_provider-key-pub.pem  
│   │           └── nginx-custom-static-sso.template  
│   └── target  
│       ├── api-gateway-0.4.0-SNAPSHOT.jar  
│       ├── docker  
│       │   ├── build.timestamp  
│       │   └── unige  
│       │       └── api-gateway  
│       │           └── latest  
│       │               ├── build  
│       │               │   ├── Dockerfile  
│       │               │   └── maven  
│       │               │       └── tmp  
│       │               │           └── api-gateway-0.4.0-SNAPSHOT.jar  
│       │               ├── tmp  
│       │               │   └── docker-build.tar  
│       │               └── work  
│       ├── failsafe-reports  
│       │   └── failsafe-summary.xml  
│       └── maven-archiver  
│           └── pom.properties  
├── counterparty-service  
│   ├── lombok.config  
│   ├── pom.xml  
│   ├── src  
│   │   ├── main  
│   │   │   ├── java  
│   │   │   │   ├── api  
│   │   │   │   │   ├── CORSFilter.java  
│   │   │   │   │   ├── CounterpartyRestService.java  
│   │   │   │   │   └── JaxRsActivator.java  
│   │   │   │   └── domain  
│   │   │   │       ├── model  
│   │   │   │       │   ├── Address.java  
│   │   │   │       │   ├── Counterparty.java  
│   │   │   │       │   ├── Registration.java  
│   │   │   │       │   └── STATUS.java  
│   │   │   │       └── service  
│   │   │   │           ├── CounterpartyServiceImpl.java  
│   │   │   │           └── CounterpartyService.java  
│   │   │   └── resources  
│   │   │       ├── META-INF  
│   │   │       │   ├── counterparties_test_data.sql  
│   │   │       │   └── persistence.xml  
│   │   │       ├── modules  
│   │   │       │   └── org  
│   │   │       │       └── postgresql  
│   │   │       │           └── main  
│   │   │       │               └── module.xml  
│   │   │       └── project-defaults.yml  
│   │   └── test  
│   │       ├── java  
│   │       │   ├── api  
│   │       │   │   ├── CORSFilterTest.java  
│   │       │   │   └── CounterpartyRestServiceIT.java  
│   │       │   └── domain  
│   │       │       └── service  
│   │       │           └── CounterpartyServiceImplTest.java  
│   │       └── resources  
│   │           └── META-INF  
│   │               ├── counterparties_test_data.sql  
│   │               └── persistence.xml  
│   └── target  
│       ├── classes  
│       │   ├── api  
│       │   │   ├── CORSFilter.class  
│       │   │   ├── CounterpartyRestService.class  
│       │   │   └── JaxRsActivator.class  
│       │   ├── domain  
│       │   │   ├── model  
│       │   │   │   ├── Address.class  
│       │   │   │   ├── Counterparty.class  
│       │   │   │   ├── Registration.class  
│       │   │   │   └── STATUS.class  
│       │   │   └── service  
│       │   │       ├── CounterpartyService.class  
│       │   │       └── CounterpartyServiceImpl.class  
│       │   ├── META-INF  
│       │   │   ├── counterparties_test_data.sql  
│       │   │   └── persistence.xml  
│       │   ├── modules  
│       │   │   └── org  
│       │   │       └── postgresql  
│       │   │           └── main  
│       │   │               └── module.xml  
│       │   └── project-defaults.yml  
│       ├── counterparty-service-0.4.0-SNAPSHOT  
│       │   ├── META-INF  
│       │   └── WEB-INF  
│       │       ├── classes  
│       │       │   ├── api  
│       │       │   │   ├── CORSFilter.class  
│       │       │   │   ├── CounterpartyRestService.class  
│       │       │   │   └── JaxRsActivator.class  
│       │       │   ├── domain  
│       │       │   │   ├── model  
│       │       │   │   │   ├── Address.class  
│       │       │   │   │   ├── Counterparty.class  
│       │       │   │   │   ├── Registration.class  
│       │       │   │   │   └── STATUS.class  
│       │       │   │   └── service  
│       │       │   │       ├── CounterpartyService.class  
│       │       │   │       └── CounterpartyServiceImpl.class  
│       │       │   ├── META-INF  
│       │       │   │   ├── counterparties_test_data.sql  
│       │       │   │   └── persistence.xml  
│       │       │   ├── modules  
│       │       │   │   └── org  
│       │       │   │       └── postgresql  
│       │       │   │           └── main  
│       │       │   │               └── module.xml  
│       │       │   └── project-defaults.yml  
│       │       └── lib  
│       │           ├── asm-7.1.jar  
│       │           ├── asm-analysis-7.1.jar  
│       │           ├── asm-commons-7.1.jar  
│       │           ├── asm-tree-7.1.jar  
│       │           ├── bean-validation-2.6.0.Final.jar  
│       │           ├── bootstrap-2.6.0.Final.jar  
│       │           ├── cdi-2.6.0.Final.jar  
│       │           ├── cdi-config-2.6.0.Final.jar  
│       │           ├── config-api-1.9.0.jar  
│       │           ├── config-api-runtime-1.9.0.jar  
│       │           ├── connector-2.6.0.Final.jar  
│       │           ├── container-2.6.0.Final.jar  
│       │           ├── datasources-2.6.0.Final.jar  
│       │           ├── ee-2.6.0.Final.jar  
│       │           ├── elytron-2.6.0.Final.jar  
│       │           ├── h2-1.4.200.jar  
│       │           ├── infinispan-2.6.0.Final.jar  
│       │           ├── infinispan-commons-9.4.16.Final.jar  
│       │           ├── infinispan-core-9.4.16.Final.jar  
│       │           ├── io-2.6.0.Final.jar  
│       │           ├── ironjacamar-jdbc-1.4.17.Final.jar  
│       │           ├── jackson-annotations-2.9.10.jar  
│       │           ├── jackson-core-2.9.10.jar  
│       │           ├── jackson-databind-2.9.10.1.jar  
│       │           ├── jackson-jaxrs-base-2.9.10.jar  
│       │           ├── jackson-jaxrs-json-provider-2.9.10.jar  
│       │           ├── jackson-module-jaxb-annotations-2.9.10.jar  
│       │           ├── jakarta.el-3.0.2.jar  
│       │           ├── jakarta.enterprise.cdi-api-2.0.2.jar  
│       │           ├── jakarta.inject-api-1.0.jar  
│       │           ├── jakarta.persistence-api-2.2.3.jar  
│       │           ├── jakarta.validation-api-2.0.2.jar  
│       │           ├── jandex-2.1.2.Final.jar  
│       │           ├── jaxrs-2.6.0.Final.jar  
│       │           ├── jaxrs-cdi-2.6.0.Final.jar  
│       │           ├── jboss-annotations-api_1.3_spec-2.0.1.Final.jar  
│       │           ├── jboss-concurrency-api_1.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-connector-api_1.7_spec-2.0.0.Final.jar  
│       │           ├── jboss-el-api_3.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-interceptors-api_1.2_spec-2.0.0.Final.jar  
│       │           ├── jboss-jaxrs-api_2.1_spec-2.0.0.Final.jar  
│       │           ├── jboss-logging-3.4.1.Final.jar  
│       │           ├── jboss-msc-1.4.11.Final.jar  
│       │           ├── jboss-servlet-api_4.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-threads-2.3.2.Final.jar  
│       │           ├── jboss-transaction-api_1.3_spec-2.0.0.Final.jar  
│       │           ├── jboss-websocket-api_1.1_spec-2.0.0.Final.jar  
│       │           ├── jca-2.6.0.Final.jar  
│       │           ├── jmx-2.6.0.Final.jar  
│       │           ├── jpa-2.6.0.Final.jar  
│       │           ├── logging-2.6.0.Final.jar  
│       │           ├── lombok-1.18.12.jar  
│       │           ├── meta-spi-2.6.0.Final.jar  
│       │           ├── msc-2.6.0.Final.jar  
│       │           ├── naming-2.6.0.Final.jar  
│       │           ├── narayana-jts-idlj-5.9.8.Final.jar  
│       │           ├── openjdk-orb-8.0.8.Final.jar  
│       │           ├── postgresql-42.2.5.jar  
│       │           ├── remoting-2.6.0.Final.jar  
│       │           ├── request-controller-2.6.0.Final.jar  
│       │           ├── security-2.6.0.Final.jar  
│       │           ├── shrinkwrap-api-1.2.6.jar  
│       │           ├── shrinkwrap-descriptors-api-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-spi-2.0.0.jar  
│       │           ├── shrinkwrap-impl-base-1.2.6.jar  
│       │           ├── shrinkwrap-spi-1.2.6.jar  
│       │           ├── spi-2.6.0.Final.jar  
│       │           ├── swagger-2.6.0.Final.jar  
│       │           ├── swagger-annotations-1.5.22.jar  
│       │           ├── thorntail-jdk-specific-2.jar  
│       │           ├── transactions-2.6.0.Final.jar  
│       │           ├── undertow-2.6.0.Final.jar  
│       │           ├── undertow-core-2.0.27.Final.jar  
│       │           ├── undertow-servlet-2.0.27.Final.jar  
│       │           ├── wildfly-common-1.5.1.Final.jar  
│       │           ├── xnio-api-3.3.8.Final.jar  
│       │           └── xnio-nio-3.3.8.Final.jar  
│       ├── counterparty-service-0.4.0-SNAPSHOT-thorntail.jar  
│       ├── counterparty-service-0.4.0-SNAPSHOT.war  
│       ├── counterparty-service-0.4.0-SNAPSHOT.war.original  
│       ├── coverage-merged.exec  
│       ├── docker  
│       │   ├── build.timestamp  
│       │   └── unige  
│       │       └── counterparty-service  
│       │           └── latest  
│       │               ├── build  
│       │               │   ├── Dockerfile  
│       │               │   └── maven  
│       │               │       └── opt  
│       │               │           └── counterparty-service-0.4.0-SNAPSHOT-thorntail.jar  
│       │               ├── tmp  
│       │               │   └── docker-build.tar  
│       │               └── work  
│       ├── failsafe-reports  
│       │   ├── api.CounterpartyRestServiceIT.txt  
│       │   ├── failsafe-summary.xml  
│       │   └── TEST-api.CounterpartyRestServiceIT.xml  
│       ├── generated-sources  
│       │   └── annotations  
│       ├── generated-test-sources  
│       │   └── test-annotations  
│       ├── jacoco.exec  
│       ├── jacoco-it.exec  
│       ├── maven-archiver  
│       │   └── pom.properties  
│       ├── maven-status  
│       │   └── maven-compiler-plugin  
│       │       ├── compile  
│       │       │   └── default-compile  
│       │       │       ├── createdFiles.lst  
│       │       │       └── inputFiles.lst  
│       │       └── testCompile  
│       │           └── default-testCompile  
│       │               ├── createdFiles.lst  
│       │               └── inputFiles.lst  
│       ├── site  
│       │   └── jacoco  
│       │       ├── api  
│       │       │   ├── CORSFilter.html  
│       │       │   ├── CORSFilter.java.html  
│       │       │   ├── CounterpartyRestService.html  
│       │       │   ├── CounterpartyRestService.java.html  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── JaxRsActivator.html  
│       │       │   └── JaxRsActivator.java.html  
│       │       ├── domain.model  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── STATUS.html  
│       │       │   └── STATUS.java.html  
│       │       ├── domain.service  
│       │       │   ├── CounterpartyServiceImpl.html  
│       │       │   ├── CounterpartyServiceImpl.java.html  
│       │       │   ├── index.html  
│       │       │   └── index.source.html  
│       │       ├── index.html  
│       │       ├── jacoco.csv  
│       │       ├── jacoco-resources  
│       │       │   ├── branchfc.gif  
│       │       │   ├── branchnc.gif  
│       │       │   ├── branchpc.gif  
│       │       │   ├── bundle.gif  
│       │       │   ├── class.gif  
│       │       │   ├── down.gif  
│       │       │   ├── greenbar.gif  
│       │       │   ├── group.gif  
│       │       │   ├── method.gif  
│       │       │   ├── package.gif  
│       │       │   ├── prettify.css  
│       │       │   ├── prettify.js  
│       │       │   ├── redbar.gif  
│       │       │   ├── report.css  
│       │       │   ├── report.gif  
│       │       │   ├── session.gif  
│       │       │   ├── sort.gif  
│       │       │   ├── sort.js  
│       │       │   ├── source.gif  
│       │       │   └── up.gif  
│       │       ├── jacoco-sessions.html  
│       │       └── jacoco.xml  
│       ├── surefire-reports  
│       │   ├── api.CORSFilterTest.txt  
│       │   ├── domain.service.CounterpartyServiceImplTest.txt  
│       │   ├── TEST-api.CORSFilterTest.xml  
│       │   └── TEST-domain.service.CounterpartyServiceImplTest.xml  
│       └── test-classes  
│           ├── api  
│           │   ├── CORSFilterTest.class  
│           │   └── CounterpartyRestServiceIT.class  
│           ├── domain  
│           │   └── service  
│           │       └── CounterpartyServiceImplTest.class  
│           └── META-INF  
│               ├── counterparties_test_data.sql  
│               └── persistence.xml  
├── docker-compose  
│   ├── certs  
│   │   ├── financial-app.com.crt  
│   │   ├── financial-app.com.key  
│   │   ├── keycloak_rsa_provider.crt  
│   │   ├── keycloak_rsa_provider.csr  
│   │   ├── keycloak_rsa_provider-key.pem  
│   │   └── keycloak_rsa_provider-key-pub.pem  
│   ├── clean.sh  
│   ├── docker-compose-api-gw.yml  
│   ├── docker-compose-log.yml  
│   ├── docker-compose-microservices.yml  
│   ├── elk-pipeline  
│   │   └── logstash.conf  
│   ├── iam-config  
│   │   ├── master.realm.json  
│   │   └── realms.json  
│   ├── target  
│   │   └── zk-single-kafka-single  
│   │       ├── kafka1  
│   │       │   └── data  
│   │       │       ├── cleaner-offset-checkpoint  
│   │       │       ├── __confluent.support.metrics-0  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-0  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-1  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-10  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-11  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-12  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-13  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-14  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-15  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-16  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-17  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-18  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-19  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-2  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-20  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-21  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-22  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-23  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-24  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-25  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-26  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-27  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-28  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-29  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-3  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-30  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-31  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-32  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-33  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-34  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-35  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-36  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-37  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-38  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-39  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-4  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-40  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-41  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-42  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-43  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-44  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-45  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-46  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-47  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-48  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-49  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-5  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-6  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-7  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-8  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── __consumer_offsets-9  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   ├── 00000000000000000747.snapshot  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── instruments-0  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── instrumentsReq-0  
│   │       │       │   ├── 00000000000000000000.index  
│   │       │       │   ├── 00000000000000000000.log  
│   │       │       │   ├── 00000000000000000000.timeindex  
│   │       │       │   └── leader-epoch-checkpoint  
│   │       │       ├── log-start-offset-checkpoint  
│   │       │       ├── meta.properties  
│   │       │       ├── recovery-point-offset-checkpoint  
│   │       │       └── replication-offset-checkpoint  
│   │       └── zoo1  
│   │           ├── data  
│   │           │   ├── myid  
│   │           │   └── version-2  
│   │           └── datalog  
│   │               └── version-2  
│   │                   └── log.1  
│   └── test-data  
│       ├── counterparties  
│       │   └── counterparties.sql  
│       └── instruments  
│           └── instruments.sql  
├── helm-charts  
│   └── microservices  
│       ├── Chart.lock  
│       ├── charts  
│       │   ├── kafka-7.2.9.tgz  
│       │   ├── keycloak-7.4.0.tgz  
│       │   ├── nginx-ingress-1.27.0.tgz  
│       │   └── postgresql-7.7.2.tgz  
│       ├── Chart.yaml  
│       ├── readme.md  
│       ├── templates  
│       │   ├── configmap.yaml  
│       │   ├── counterparty-deployment.yaml  
│       │   ├── _helpers.tpl  
│       │   ├── ingress.yaml  
│       │   ├── instrument-deployment.yaml  
│       │   ├── NOTES.txt  
│       │   ├── serviceaccount.yaml  
│       │   ├── service.yaml  
│       │   ├── tests  
│       │   │   └── test-connection.yaml  
│       │   ├── ui-deployment.yaml  
│       │   └── valuation-deployment.yaml  
│       ├── test-data  
│       │   ├── 100_counterparties.sql.gz  
│       │   ├── 200_instruments.sql.gz  
│       │   └── app-config.json  
│       └── values.yaml  
├── instrument-service  
│   ├── lombok.config  
│   ├── pom.xml  
│   ├── src  
│   │   ├── main  
│   │   │   ├── java  
│   │   │   │   ├── api  
│   │   │   │   │   ├── msg  
│   │   │   │   │   │   ├── InstrumentConsumer.java  
│   │   │   │   │   │   └── InstrumentProducer.java  
│   │   │   │   │   └── rest  
│   │   │   │   │       ├── CORSFilter.java  
│   │   │   │   │       ├── InstrumentRestService.java  
│   │   │   │   │       └── JaxRsActivator.java  
│   │   │   │   └── domain  
│   │   │   │       ├── model  
│   │   │   │       │   ├── Bond.java  
│   │   │   │       │   ├── Commodity.java  
│   │   │   │       │   ├── Deposit.java  
│   │   │   │       │   ├── Derivative.java  
│   │   │   │       │   ├── Forward.java  
│   │   │   │       │   ├── Future.java  
│   │   │   │       │   ├── Instrument.java  
│   │   │   │       │   ├── Loan.java  
│   │   │   │       │   ├── Option.java  
│   │   │   │       │   ├── Security.java  
│   │   │   │       │   ├── Stock.java  
│   │   │   │       │   ├── Swap.java  
│   │   │   │       │   └── Warrant.java  
│   │   │   │       └── service  
│   │   │   │           ├── InstrumentServiceImpl.java  
│   │   │   │           └── InstrumentService.java  
│   │   │   └── resources  
│   │   │       ├── META-INF  
│   │   │       │   ├── instruments_test_data.sql  
│   │   │       │   └── persistence.xml  
│   │   │       ├── modules  
│   │   │       │   └── org  
│   │   │       │       └── postgresql  
│   │   │       │           └── main  
│   │   │       │               └── module.xml  
│   │   │       └── project-defaults.yml  
│   │   └── test  
│   │       ├── java  
│   │       │   ├── api  
│   │       │   │   ├── msg  
│   │       │   │   │   ├── InstrumentConsumerTest.java  
│   │       │   │   │   └── InstrumentProducerTest.java  
│   │       │   │   └── rest  
│   │       │   │       ├── CORSFilterTest.java  
│   │       │   │       └── InstrumentRestServiceIT.java  
│   │       │   └── domain  
│   │       │       └── service  
│   │       │           └── InstrumentServiceImplTest.java  
│   │       └── resources  
│   │           └── META-INF  
│   │               └── persistence.xml  
│   └── target  
│       ├── classes  
│       │   ├── api  
│       │   │   ├── msg  
│       │   │   │   ├── InstrumentConsumer.class  
│       │   │   │   └── InstrumentProducer.class  
│       │   │   └── rest  
│       │   │       ├── CORSFilter.class  
│       │   │       ├── InstrumentRestService.class  
│       │   │       └── JaxRsActivator.class  
│       │   ├── domain  
│       │   │   ├── model  
│       │   │   │   ├── Bond.class  
│       │   │   │   ├── Commodity.class  
│       │   │   │   ├── Deposit.class  
│       │   │   │   ├── Derivative.class  
│       │   │   │   ├── Forward.class  
│       │   │   │   ├── Future.class  
│       │   │   │   ├── Instrument.class  
│       │   │   │   ├── Loan.class  
│       │   │   │   ├── Option.class  
│       │   │   │   ├── Security.class  
│       │   │   │   ├── Stock.class  
│       │   │   │   ├── Swap.class  
│       │   │   │   └── Warrant.class  
│       │   │   └── service  
│       │   │       ├── InstrumentService.class  
│       │   │       └── InstrumentServiceImpl.class  
│       │   ├── META-INF  
│       │   │   ├── instruments_test_data.sql  
│       │   │   └── persistence.xml  
│       │   ├── modules  
│       │   │   └── org  
│       │   │       └── postgresql  
│       │   │           └── main  
│       │   │               └── module.xml  
│       │   └── project-defaults.yml  
│       ├── coverage-merged.exec  
│       ├── docker  
│       │   ├── build.timestamp  
│       │   └── unige  
│       │       └── instrument-service  
│       │           └── latest  
│       │               ├── build  
│       │               │   ├── Dockerfile  
│       │               │   └── maven  
│       │               │       └── opt  
│       │               │           └── instrument-service-0.4.0-SNAPSHOT-thorntail.jar  
│       │               ├── tmp  
│       │               │   └── docker-build.tar  
│       │               └── work  
│       ├── failsafe-reports  
│       │   ├── api.rest.InstrumentRestServiceIT.txt  
│       │   ├── failsafe-summary.xml  
│       │   └── TEST-api.rest.InstrumentRestServiceIT.xml  
│       ├── generated-sources  
│       │   └── annotations  
│       ├── generated-test-sources  
│       │   └── test-annotations  
│       ├── instrument-service-0.4.0-SNAPSHOT  
│       │   ├── META-INF  
│       │   └── WEB-INF  
│       │       ├── classes  
│       │       │   ├── api  
│       │       │   │   ├── msg  
│       │       │   │   │   ├── InstrumentConsumer.class  
│       │       │   │   │   └── InstrumentProducer.class  
│       │       │   │   └── rest  
│       │       │   │       ├── CORSFilter.class  
│       │       │   │       ├── InstrumentRestService.class  
│       │       │   │       └── JaxRsActivator.class  
│       │       │   ├── domain  
│       │       │   │   ├── model  
│       │       │   │   │   ├── Bond.class  
│       │       │   │   │   ├── Commodity.class  
│       │       │   │   │   ├── Deposit.class  
│       │       │   │   │   ├── Derivative.class  
│       │       │   │   │   ├── Forward.class  
│       │       │   │   │   ├── Future.class  
│       │       │   │   │   ├── Instrument.class  
│       │       │   │   │   ├── Loan.class  
│       │       │   │   │   ├── Option.class  
│       │       │   │   │   ├── Security.class  
│       │       │   │   │   ├── Stock.class  
│       │       │   │   │   ├── Swap.class  
│       │       │   │   │   └── Warrant.class  
│       │       │   │   └── service  
│       │       │   │       ├── InstrumentService.class  
│       │       │   │       └── InstrumentServiceImpl.class  
│       │       │   ├── META-INF  
│       │       │   │   ├── instruments_test_data.sql  
│       │       │   │   └── persistence.xml  
│       │       │   ├── modules  
│       │       │   │   └── org  
│       │       │   │       └── postgresql  
│       │       │   │           └── main  
│       │       │   │               └── module.xml  
│       │       │   └── project-defaults.yml  
│       │       └── lib  
│       │           ├── asm-7.1.jar  
│       │           ├── asm-analysis-7.1.jar  
│       │           ├── asm-commons-7.1.jar  
│       │           ├── asm-tree-7.1.jar  
│       │           ├── bean-validation-2.6.0.Final.jar  
│       │           ├── bootstrap-2.6.0.Final.jar  
│       │           ├── cdi-2.6.0.Final.jar  
│       │           ├── cdi-config-2.6.0.Final.jar  
│       │           ├── config-api-1.9.0.jar  
│       │           ├── config-api-runtime-1.9.0.jar  
│       │           ├── connect-api-1.0.0.jar  
│       │           ├── connect-json-1.0.0.jar  
│       │           ├── connector-2.6.0.Final.jar  
│       │           ├── container-2.6.0.Final.jar  
│       │           ├── datasources-2.6.0.Final.jar  
│       │           ├── ee-2.6.0.Final.jar  
│       │           ├── elytron-2.6.0.Final.jar  
│       │           ├── h2-1.4.200.jar  
│       │           ├── infinispan-2.6.0.Final.jar  
│       │           ├── infinispan-commons-9.4.16.Final.jar  
│       │           ├── infinispan-core-9.4.16.Final.jar  
│       │           ├── io-2.6.0.Final.jar  
│       │           ├── ironjacamar-jdbc-1.4.17.Final.jar  
│       │           ├── jackson-annotations-2.9.10.jar  
│       │           ├── jackson-core-2.9.10.jar  
│       │           ├── jackson-databind-2.9.10.1.jar  
│       │           ├── jackson-jaxrs-base-2.9.10.jar  
│       │           ├── jackson-jaxrs-json-provider-2.9.10.jar  
│       │           ├── jackson-module-jaxb-annotations-2.9.10.jar  
│       │           ├── jakarta.el-3.0.2.jar  
│       │           ├── jakarta.enterprise.cdi-api-2.0.2.jar  
│       │           ├── jakarta.inject-api-1.0.jar  
│       │           ├── jakarta.persistence-api-2.2.3.jar  
│       │           ├── jakarta.validation-api-2.0.2.jar  
│       │           ├── jandex-2.1.2.Final.jar  
│       │           ├── jaxrs-2.6.0.Final.jar  
│       │           ├── jaxrs-cdi-2.6.0.Final.jar  
│       │           ├── jboss-annotations-api_1.3_spec-2.0.1.Final.jar  
│       │           ├── jboss-concurrency-api_1.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-connector-api_1.7_spec-2.0.0.Final.jar  
│       │           ├── jboss-el-api_3.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-interceptors-api_1.2_spec-2.0.0.Final.jar  
│       │           ├── jboss-jaxrs-api_2.1_spec-2.0.0.Final.jar  
│       │           ├── jboss-logging-3.4.1.Final.jar  
│       │           ├── jboss-msc-1.4.11.Final.jar  
│       │           ├── jboss-servlet-api_4.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-threads-2.3.2.Final.jar  
│       │           ├── jboss-transaction-api_1.3_spec-2.0.0.Final.jar  
│       │           ├── jboss-websocket-api_1.1_spec-2.0.0.Final.jar  
│       │           ├── jca-2.6.0.Final.jar  
│       │           ├── jmx-2.6.0.Final.jar  
│       │           ├── jpa-2.6.0.Final.jar  
│       │           ├── kafka-cdi-extension-0.1.0.jar  
│       │           ├── kafka-clients-1.0.0.jar  
│       │           ├── kafka-streams-1.0.0.jar  
│       │           ├── logging-2.6.0.Final.jar  
│       │           ├── lombok-1.18.12.jar  
│       │           ├── lz4-java-1.4.jar  
│       │           ├── meta-spi-2.6.0.Final.jar  
│       │           ├── msc-2.6.0.Final.jar  
│       │           ├── naming-2.6.0.Final.jar  
│       │           ├── narayana-jts-idlj-5.9.8.Final.jar  
│       │           ├── openjdk-orb-8.0.8.Final.jar  
│       │           ├── postgresql-42.2.5.jar  
│       │           ├── remoting-2.6.0.Final.jar  
│       │           ├── request-controller-2.6.0.Final.jar  
│       │           ├── rocksdbjni-5.7.3.jar  
│       │           ├── security-2.6.0.Final.jar  
│       │           ├── shrinkwrap-api-1.2.6.jar  
│       │           ├── shrinkwrap-descriptors-api-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-spi-2.0.0.jar  
│       │           ├── shrinkwrap-impl-base-1.2.6.jar  
│       │           ├── shrinkwrap-spi-1.2.6.jar  
│       │           ├── slf4j-api-1.7.25.jar  
│       │           ├── snappy-java-1.1.4.jar  
│       │           ├── spi-2.6.0.Final.jar  
│       │           ├── swagger-2.6.0.Final.jar  
│       │           ├── swagger-annotations-1.5.22.jar  
│       │           ├── thorntail-jdk-specific-2.jar  
│       │           ├── transactions-2.6.0.Final.jar  
│       │           ├── undertow-2.6.0.Final.jar  
│       │           ├── undertow-core-2.0.27.Final.jar  
│       │           ├── undertow-servlet-2.0.27.Final.jar  
│       │           ├── wildfly-common-1.5.1.Final.jar  
│       │           ├── xnio-api-3.3.8.Final.jar  
│       │           └── xnio-nio-3.3.8.Final.jar  
│       ├── instrument-service-0.4.0-SNAPSHOT-thorntail.jar  
│       ├── instrument-service-0.4.0-SNAPSHOT.war  
│       ├── instrument-service-0.4.0-SNAPSHOT.war.original  
│       ├── jacoco.exec  
│       ├── jacoco-it.exec  
│       ├── maven-archiver  
│       │   └── pom.properties  
│       ├── maven-status  
│       │   └── maven-compiler-plugin  
│       │       ├── compile  
│       │       │   └── default-compile  
│       │       │       ├── createdFiles.lst  
│       │       │       └── inputFiles.lst  
│       │       └── testCompile  
│       │           └── default-testCompile  
│       │               ├── createdFiles.lst  
│       │               └── inputFiles.lst  
│       ├── site  
│       │   └── jacoco  
│       │       ├── api.msg  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── InstrumentConsumer.html  
│       │       │   ├── InstrumentConsumer.java.html  
│       │       │   ├── InstrumentProducer.html  
│       │       │   └── InstrumentProducer.java.html  
│       │       ├── api.rest  
│       │       │   ├── CORSFilter.html  
│       │       │   ├── CORSFilter.java.html  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── InstrumentRestService.html  
│       │       │   ├── InstrumentRestService.java.html  
│       │       │   ├── JaxRsActivator.html  
│       │       │   └── JaxRsActivator.java.html  
│       │       ├── domain.service  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── InstrumentServiceImpl.html  
│       │       │   └── InstrumentServiceImpl.java.html  
│       │       ├── index.html  
│       │       ├── jacoco.csv  
│       │       ├── jacoco-resources  
│       │       │   ├── branchfc.gif  
│       │       │   ├── branchnc.gif  
│       │       │   ├── branchpc.gif  
│       │       │   ├── bundle.gif  
│       │       │   ├── class.gif  
│       │       │   ├── down.gif  
│       │       │   ├── greenbar.gif  
│       │       │   ├── group.gif  
│       │       │   ├── method.gif  
│       │       │   ├── package.gif  
│       │       │   ├── prettify.css  
│       │       │   ├── prettify.js  
│       │       │   ├── redbar.gif  
│       │       │   ├── report.css  
│       │       │   ├── report.gif  
│       │       │   ├── session.gif  
│       │       │   ├── sort.gif  
│       │       │   ├── sort.js  
│       │       │   ├── source.gif  
│       │       │   └── up.gif  
│       │       ├── jacoco-sessions.html  
│       │       └── jacoco.xml  
│       ├── surefire-reports  
│       │   ├── api.msg.InstrumentConsumerTest.txt  
│       │   ├── api.msg.InstrumentProducerTest.txt  
│       │   ├── api.rest.CORSFilterTest.txt  
│       │   ├── domain.service.InstrumentServiceImplTest.txt  
│       │   ├── TEST-api.msg.InstrumentConsumerTest.xml  
│       │   ├── TEST-api.msg.InstrumentProducerTest.xml  
│       │   ├── TEST-api.rest.CORSFilterTest.xml  
│       │   └── TEST-domain.service.InstrumentServiceImplTest.xml  
│       └── test-classes  
│           ├── api  
│           │   ├── msg  
│           │   │   ├── InstrumentConsumerTest.class  
│           │   │   └── InstrumentProducerTest.class  
│           │   └── rest  
│           │       ├── CORSFilterTest.class  
│           │       └── InstrumentRestServiceIT.class  
│           ├── domain  
│           │   └── service  
│           │       ├── InstrumentServiceImplTest$1.class  
│           │       └── InstrumentServiceImplTest.class  
│           └── META-INF  
│               └── persistence.xml  
├── LICENSE  
├── pom.xml  
├── README.md  
├── regulatory-service  
│   ├── lombok.config  
│   ├── pom.xml  
│   ├── src  
│   │   ├── main  
│   │   │   └── java  
│   │   │       ├── api  
│   │   │       │   ├── CORSFilter.java  
│   │   │       │   ├── JaxRsActivator.java  
│   │   │       │   └── RegulatoryRestService.java  
│   │   │       └── domain  
│   │   │           └── service  
│   │   │               ├── RegulatoryServiceImpl.java  
│   │   │               └── RegulatoryService.java  
│   │   └── test  
│   │       ├── java  
│   │       │   └── api  
│   │       │       ├── CORSFilterTest.java  
│   │       │       └── RegulatoryRestServiceIT.java  
│   │       └── resources  
│   │           └── META-INF  
│   │               └── persistence.xml  
│   └── target  
│       ├── classes  
│       │   ├── api  
│       │   │   ├── CORSFilter.class  
│       │   │   ├── JaxRsActivator.class  
│       │   │   └── RegulatoryRestService.class  
│       │   └── domain  
│       │       └── service  
│       │           ├── RegulatoryService.class  
│       │           └── RegulatoryServiceImpl.class  
│       ├── coverage-merged.exec  
│       ├── docker  
│       │   ├── build.timestamp  
│       │   └── unige  
│       │       └── regulatory-service  
│       │           └── latest  
│       │               ├── build  
│       │               │   ├── Dockerfile  
│       │               │   └── maven  
│       │               │       └── opt  
│       │               │           └── regulatory-service-0.4.0-SNAPSHOT-thorntail.jar  
│       │               ├── tmp  
│       │               │   └── docker-build.tar  
│       │               └── work  
│       ├── failsafe-reports  
│       │   ├── api.RegulatoryRestServiceIT.txt  
│       │   ├── failsafe-summary.xml  
│       │   └── TEST-api.RegulatoryRestServiceIT.xml  
│       ├── generated-sources  
│       │   └── annotations  
│       ├── generated-test-sources  
│       │   └── test-annotations  
│       ├── jacoco.exec  
│       ├── jacoco-it.exec  
│       ├── maven-archiver  
│       │   └── pom.properties  
│       ├── maven-status  
│       │   └── maven-compiler-plugin  
│       │       ├── compile  
│       │       │   └── default-compile  
│       │       │       ├── createdFiles.lst  
│       │       │       └── inputFiles.lst  
│       │       └── testCompile  
│       │           └── default-testCompile  
│       │               ├── createdFiles.lst  
│       │               └── inputFiles.lst  
│       ├── regulatory-service-0.4.0-SNAPSHOT  
│       │   ├── META-INF  
│       │   └── WEB-INF  
│       │       ├── classes  
│       │       │   ├── api  
│       │       │   │   ├── CORSFilter.class  
│       │       │   │   ├── JaxRsActivator.class  
│       │       │   │   └── RegulatoryRestService.class  
│       │       │   └── domain  
│       │       │       └── service  
│       │       │           ├── RegulatoryService.class  
│       │       │           └── RegulatoryServiceImpl.class  
│       │       └── lib  
│       │           ├── asm-7.1.jar  
│       │           ├── asm-analysis-7.1.jar  
│       │           ├── asm-commons-7.1.jar  
│       │           ├── asm-tree-7.1.jar  
│       │           ├── bean-validation-2.6.0.Final.jar  
│       │           ├── bootstrap-2.6.0.Final.jar  
│       │           ├── cdi-2.6.0.Final.jar  
│       │           ├── cdi-config-2.6.0.Final.jar  
│       │           ├── config-api-1.9.0.jar  
│       │           ├── config-api-runtime-1.9.0.jar  
│       │           ├── connector-2.6.0.Final.jar  
│       │           ├── container-2.6.0.Final.jar  
│       │           ├── datasources-2.6.0.Final.jar  
│       │           ├── ee-2.6.0.Final.jar  
│       │           ├── elytron-2.6.0.Final.jar  
│       │           ├── h2-1.4.200.jar  
│       │           ├── infinispan-2.6.0.Final.jar  
│       │           ├── infinispan-commons-9.4.16.Final.jar  
│       │           ├── infinispan-core-9.4.16.Final.jar  
│       │           ├── io-2.6.0.Final.jar  
│       │           ├── ironjacamar-jdbc-1.4.17.Final.jar  
│       │           ├── jackson-annotations-2.9.10.jar  
│       │           ├── jackson-core-2.9.10.jar  
│       │           ├── jackson-databind-2.9.10.1.jar  
│       │           ├── jackson-jaxrs-base-2.9.10.jar  
│       │           ├── jackson-jaxrs-json-provider-2.9.10.jar  
│       │           ├── jackson-module-jaxb-annotations-2.9.10.jar  
│       │           ├── jakarta.el-3.0.2.jar  
│       │           ├── jakarta.enterprise.cdi-api-2.0.2.jar  
│       │           ├── jakarta.inject-api-1.0.jar  
│       │           ├── jakarta.persistence-api-2.2.3.jar  
│       │           ├── jakarta.validation-api-2.0.2.jar  
│       │           ├── jandex-2.1.2.Final.jar  
│       │           ├── jaxrs-2.6.0.Final.jar  
│       │           ├── jaxrs-cdi-2.6.0.Final.jar  
│       │           ├── jboss-annotations-api_1.3_spec-2.0.1.Final.jar  
│       │           ├── jboss-concurrency-api_1.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-connector-api_1.7_spec-2.0.0.Final.jar  
│       │           ├── jboss-el-api_3.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-interceptors-api_1.2_spec-2.0.0.Final.jar  
│       │           ├── jboss-jaxrs-api_2.1_spec-2.0.0.Final.jar  
│       │           ├── jboss-logging-3.4.1.Final.jar  
│       │           ├── jboss-msc-1.4.11.Final.jar  
│       │           ├── jboss-servlet-api_4.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-threads-2.3.2.Final.jar  
│       │           ├── jboss-transaction-api_1.3_spec-2.0.0.Final.jar  
│       │           ├── jboss-websocket-api_1.1_spec-2.0.0.Final.jar  
│       │           ├── jca-2.6.0.Final.jar  
│       │           ├── jmx-2.6.0.Final.jar  
│       │           ├── jpa-2.6.0.Final.jar  
│       │           ├── logging-2.6.0.Final.jar  
│       │           ├── lombok-1.18.12.jar  
│       │           ├── meta-spi-2.6.0.Final.jar  
│       │           ├── msc-2.6.0.Final.jar  
│       │           ├── naming-2.6.0.Final.jar  
│       │           ├── narayana-jts-idlj-5.9.8.Final.jar  
│       │           ├── openjdk-orb-8.0.8.Final.jar  
│       │           ├── remoting-2.6.0.Final.jar  
│       │           ├── request-controller-2.6.0.Final.jar  
│       │           ├── security-2.6.0.Final.jar  
│       │           ├── shrinkwrap-api-1.2.6.jar  
│       │           ├── shrinkwrap-descriptors-api-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-spi-2.0.0.jar  
│       │           ├── shrinkwrap-impl-base-1.2.6.jar  
│       │           ├── shrinkwrap-spi-1.2.6.jar  
│       │           ├── spi-2.6.0.Final.jar  
│       │           ├── thorntail-jdk-specific-2.jar  
│       │           ├── transactions-2.6.0.Final.jar  
│       │           ├── undertow-2.6.0.Final.jar  
│       │           ├── undertow-core-2.0.27.Final.jar  
│       │           ├── undertow-servlet-2.0.27.Final.jar  
│       │           ├── wildfly-common-1.5.1.Final.jar  
│       │           ├── xnio-api-3.3.8.Final.jar  
│       │           └── xnio-nio-3.3.8.Final.jar  
│       ├── regulatory-service-0.4.0-SNAPSHOT-thorntail.jar  
│       ├── regulatory-service-0.4.0-SNAPSHOT.war  
│       ├── regulatory-service-0.4.0-SNAPSHOT.war.original  
│       ├── site  
│       │   └── jacoco  
│       │       ├── api  
│       │       │   ├── CORSFilter.html  
│       │       │   ├── CORSFilter.java.html  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── JaxRsActivator.html  
│       │       │   ├── JaxRsActivator.java.html  
│       │       │   ├── RegulatoryRestService.html  
│       │       │   └── RegulatoryRestService.java.html  
│       │       ├── domain.service  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── RegulatoryServiceImpl.html  
│       │       │   └── RegulatoryServiceImpl.java.html  
│       │       ├── index.html  
│       │       ├── jacoco.csv  
│       │       ├── jacoco-resources  
│       │       │   ├── branchfc.gif  
│       │       │   ├── branchnc.gif  
│       │       │   ├── branchpc.gif  
│       │       │   ├── bundle.gif  
│       │       │   ├── class.gif  
│       │       │   ├── down.gif  
│       │       │   ├── greenbar.gif  
│       │       │   ├── group.gif  
│       │       │   ├── method.gif  
│       │       │   ├── package.gif  
│       │       │   ├── prettify.css  
│       │       │   ├── prettify.js  
│       │       │   ├── redbar.gif  
│       │       │   ├── report.css  
│       │       │   ├── report.gif  
│       │       │   ├── session.gif  
│       │       │   ├── sort.gif  
│       │       │   ├── sort.js  
│       │       │   ├── source.gif  
│       │       │   └── up.gif  
│       │       ├── jacoco-sessions.html  
│       │       └── jacoco.xml  
│       ├── surefire-reports  
│       │   ├── api.CORSFilterTest.txt  
│       │   └── TEST-api.CORSFilterTest.xml  
│       └── test-classes  
│           ├── api  
│           │   ├── CORSFilterTest.class  
│           │   └── RegulatoryRestServiceIT.class  
│           └── META-INF  
│               └── persistence.xml  
├── SECURITY.md  
├── sonar-project.properties  
├── target  
│   └── failsafe-reports  
│       └── failsafe-summary.xml  
├── valuation-service  
│   ├── lombok.config  
│   ├── pom.xml  
│   ├── src  
│   │   ├── main  
│   │   │   ├── java  
│   │   │   │   ├── api  
│   │   │   │   │   ├── msg  
│   │   │   │   │   │   └── InstrumentConsumer.java  
│   │   │   │   │   └── rest  
│   │   │   │   │       ├── CORSFilter.java  
│   │   │   │   │       ├── JaxRsActivator.java  
│   │   │   │   │       └── ValuationRestService.java  
│   │   │   │   └── domain  
│   │   │   │       ├── model  
│   │   │   │       │   ├── Instrument.java  
│   │   │   │       │   └── PortforlioStatistics.java  
│   │   │   │       └── service  
│   │   │   │           ├── InstrumentRepository.java  
│   │   │   │           ├── InstrumentRepositoryMap.java  
│   │   │   │           ├── ValuationServiceImpl.java  
│   │   │   │           └── ValuationService.java  
│   │   │   └── resources  
│   │   │       └── project-defaults.yml  
│   │   └── test  
│   │       └── java  
│   │           ├── api  
│   │           │   ├── msg  
│   │           │   │   └── InstrumentConsumerTest.java  
│   │           │   └── rest  
│   │           │       └── CORSFilterTest.java  
│   │           └── domain  
│   │               └── service  
│   │                   ├── InstrumentRepositoryMapTest.java  
│   │                   └── ValuationServiceImplTest.java  
│   └── target  
│       ├── classes  
│       │   ├── api  
│       │   │   ├── msg  
│       │   │   │   └── InstrumentConsumer.class  
│       │   │   └── rest  
│       │   │       ├── CORSFilter.class  
│       │   │       ├── JaxRsActivator.class  
│       │   │       └── ValuationRestService.class  
│       │   ├── domain  
│       │   │   ├── model  
│       │   │   │   ├── Instrument$INSTRUMENT_TYPE.class  
│       │   │   │   ├── Instrument.class  
│       │   │   │   └── PortforlioStatistics.class  
│       │   │   └── service  
│       │   │       ├── InstrumentRepository.class  
│       │   │       ├── InstrumentRepositoryMap.class  
│       │   │       ├── ValuationService.class  
│       │   │       └── ValuationServiceImpl.class  
│       │   └── project-defaults.yml  
│       ├── coverage-merged.exec  
│       ├── docker  
│       │   ├── build.timestamp  
│       │   └── unige  
│       │       └── valuation-service  
│       │           └── latest  
│       │               ├── build  
│       │               │   ├── Dockerfile  
│       │               │   └── maven  
│       │               │       └── opt  
│       │               │           └── valuation-service-0.4.0-SNAPSHOT-thorntail.jar  
│       │               ├── tmp  
│       │               │   └── docker-build.tar  
│       │               └── work  
│       ├── failsafe-reports  
│       │   └── failsafe-summary.xml  
│       ├── generated-sources  
│       │   └── annotations  
│       ├── generated-test-sources  
│       │   └── test-annotations  
│       ├── jacoco.exec  
│       ├── jacoco-it.exec  
│       ├── maven-archiver  
│       │   └── pom.properties  
│       ├── maven-status  
│       │   └── maven-compiler-plugin  
│       │       ├── compile  
│       │       │   └── default-compile  
│       │       │       ├── createdFiles.lst  
│       │       │       └── inputFiles.lst  
│       │       └── testCompile  
│       │           └── default-testCompile  
│       │               ├── createdFiles.lst  
│       │               └── inputFiles.lst  
│       ├── site  
│       │   └── jacoco  
│       │       ├── api.msg  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── InstrumentConsumer.html  
│       │       │   └── InstrumentConsumer.java.html  
│       │       ├── api.rest  
│       │       │   ├── CORSFilter.html  
│       │       │   ├── CORSFilter.java.html  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── JaxRsActivator.html  
│       │       │   ├── JaxRsActivator.java.html  
│       │       │   ├── ValuationRestService.html  
│       │       │   └── ValuationRestService.java.html  
│       │       ├── domain.model  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── Instrument$INSTRUMENT_TYPE.html  
│       │       │   ├── Instrument.html  
│       │       │   ├── Instrument.java.html  
│       │       │   ├── PortforlioStatistics.html  
│       │       │   └── PortforlioStatistics.java.html  
│       │       ├── domain.service  
│       │       │   ├── index.html  
│       │       │   ├── index.source.html  
│       │       │   ├── InstrumentRepositoryMap.html  
│       │       │   ├── InstrumentRepositoryMap.java.html  
│       │       │   ├── ValuationServiceImpl.html  
│       │       │   └── ValuationServiceImpl.java.html  
│       │       ├── index.html  
│       │       ├── jacoco.csv  
│       │       ├── jacoco-resources  
│       │       │   ├── branchfc.gif  
│       │       │   ├── branchnc.gif  
│       │       │   ├── branchpc.gif  
│       │       │   ├── bundle.gif  
│       │       │   ├── class.gif  
│       │       │   ├── down.gif  
│       │       │   ├── greenbar.gif  
│       │       │   ├── group.gif  
│       │       │   ├── method.gif  
│       │       │   ├── package.gif  
│       │       │   ├── prettify.css  
│       │       │   ├── prettify.js  
│       │       │   ├── redbar.gif  
│       │       │   ├── report.css  
│       │       │   ├── report.gif  
│       │       │   ├── session.gif  
│       │       │   ├── sort.gif  
│       │       │   ├── sort.js  
│       │       │   ├── source.gif  
│       │       │   └── up.gif  
│       │       ├── jacoco-sessions.html  
│       │       └── jacoco.xml  
│       ├── surefire-reports  
│       │   ├── api.msg.InstrumentConsumerTest.txt  
│       │   ├── api.rest.CORSFilterTest.txt  
│       │   ├── domain.service.InstrumentRepositoryMapTest.txt  
│       │   ├── domain.service.ValuationServiceImplTest.txt  
│       │   ├── TEST-api.msg.InstrumentConsumerTest.xml  
│       │   ├── TEST-api.rest.CORSFilterTest.xml  
│       │   ├── TEST-domain.service.InstrumentRepositoryMapTest.xml  
│       │   └── TEST-domain.service.ValuationServiceImplTest.xml  
│       ├── test-classes  
│       │   ├── api  
│       │   │   ├── msg  
│       │   │   │   └── InstrumentConsumerTest.class  
│       │   │   └── rest  
│       │   │       └── CORSFilterTest.class  
│       │   └── domain  
│       │       └── service  
│       │           ├── InstrumentRepositoryMapTest.class  
│       │           └── ValuationServiceImplTest.class  
│       ├── valuation-service-0.4.0-SNAPSHOT  
│       │   ├── META-INF  
│       │   └── WEB-INF  
│       │       ├── classes  
│       │       │   ├── api  
│       │       │   │   ├── msg  
│       │       │   │   │   └── InstrumentConsumer.class  
│       │       │   │   └── rest  
│       │       │   │       ├── CORSFilter.class  
│       │       │   │       ├── JaxRsActivator.class  
│       │       │   │       └── ValuationRestService.class  
│       │       │   ├── domain  
│       │       │   │   ├── model  
│       │       │   │   │   ├── Instrument$INSTRUMENT_TYPE.class  
│       │       │   │   │   ├── Instrument.class  
│       │       │   │   │   └── PortforlioStatistics.class  
│       │       │   │   └── service  
│       │       │   │       ├── InstrumentRepository.class  
│       │       │   │       ├── InstrumentRepositoryMap.class  
│       │       │   │       ├── ValuationService.class  
│       │       │   │       └── ValuationServiceImpl.class  
│       │       │   └── project-defaults.yml  
│       │       └── lib  
│       │           ├── asm-7.1.jar  
│       │           ├── asm-analysis-7.1.jar  
│       │           ├── asm-commons-7.1.jar  
│       │           ├── asm-tree-7.1.jar  
│       │           ├── bean-validation-2.6.0.Final.jar  
│       │           ├── bootstrap-2.6.0.Final.jar  
│       │           ├── cdi-2.6.0.Final.jar  
│       │           ├── cdi-config-2.6.0.Final.jar  
│       │           ├── config-api-1.9.0.jar  
│       │           ├── config-api-runtime-1.9.0.jar  
│       │           ├── connect-api-1.0.0.jar  
│       │           ├── connect-json-1.0.0.jar  
│       │           ├── connector-2.6.0.Final.jar  
│       │           ├── container-2.6.0.Final.jar  
│       │           ├── datasources-2.6.0.Final.jar  
│       │           ├── ee-2.6.0.Final.jar  
│       │           ├── elytron-2.6.0.Final.jar  
│       │           ├── h2-1.4.200.jar  
│       │           ├── infinispan-2.6.0.Final.jar  
│       │           ├── infinispan-commons-9.4.16.Final.jar  
│       │           ├── infinispan-core-9.4.16.Final.jar  
│       │           ├── io-2.6.0.Final.jar  
│       │           ├── ironjacamar-jdbc-1.4.17.Final.jar  
│       │           ├── jackson-annotations-2.9.10.jar  
│       │           ├── jackson-core-2.9.10.jar  
│       │           ├── jackson-databind-2.9.10.1.jar  
│       │           ├── jackson-jaxrs-base-2.9.10.jar  
│       │           ├── jackson-jaxrs-json-provider-2.9.10.jar  
│       │           ├── jackson-module-jaxb-annotations-2.9.10.jar  
│       │           ├── jakarta.el-3.0.2.jar  
│       │           ├── jakarta.enterprise.cdi-api-2.0.2.jar  
│       │           ├── jakarta.inject-api-1.0.jar  
│       │           ├── jakarta.persistence-api-2.2.3.jar  
│       │           ├── jakarta.validation-api-2.0.2.jar  
│       │           ├── jandex-2.1.2.Final.jar  
│       │           ├── jaxrs-2.6.0.Final.jar  
│       │           ├── jaxrs-cdi-2.6.0.Final.jar  
│       │           ├── jboss-annotations-api_1.3_spec-2.0.1.Final.jar  
│       │           ├── jboss-concurrency-api_1.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-connector-api_1.7_spec-2.0.0.Final.jar  
│       │           ├── jboss-el-api_3.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-interceptors-api_1.2_spec-2.0.0.Final.jar  
│       │           ├── jboss-jaxrs-api_2.1_spec-2.0.0.Final.jar  
│       │           ├── jboss-logging-3.4.1.Final.jar  
│       │           ├── jboss-msc-1.4.11.Final.jar  
│       │           ├── jboss-servlet-api_4.0_spec-2.0.0.Final.jar  
│       │           ├── jboss-threads-2.3.2.Final.jar  
│       │           ├── jboss-transaction-api_1.3_spec-2.0.0.Final.jar  
│       │           ├── jboss-websocket-api_1.1_spec-2.0.0.Final.jar  
│       │           ├── jca-2.6.0.Final.jar  
│       │           ├── jmx-2.6.0.Final.jar  
│       │           ├── jpa-2.6.0.Final.jar  
│       │           ├── kafka-cdi-extension-0.1.0.jar  
│       │           ├── kafka-clients-1.0.0.jar  
│       │           ├── kafka-streams-1.0.0.jar  
│       │           ├── logging-2.6.0.Final.jar  
│       │           ├── lombok-1.18.12.jar  
│       │           ├── lz4-java-1.4.jar  
│       │           ├── meta-spi-2.6.0.Final.jar  
│       │           ├── msc-2.6.0.Final.jar  
│       │           ├── naming-2.6.0.Final.jar  
│       │           ├── narayana-jts-idlj-5.9.8.Final.jar  
│       │           ├── openjdk-orb-8.0.8.Final.jar  
│       │           ├── remoting-2.6.0.Final.jar  
│       │           ├── request-controller-2.6.0.Final.jar  
│       │           ├── rocksdbjni-5.7.3.jar  
│       │           ├── security-2.6.0.Final.jar  
│       │           ├── shrinkwrap-api-1.2.6.jar  
│       │           ├── shrinkwrap-descriptors-api-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-api-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-base-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-javaee-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-impl-jboss-2.0.0.jar  
│       │           ├── shrinkwrap-descriptors-spi-2.0.0.jar  
│       │           ├── shrinkwrap-impl-base-1.2.6.jar  
│       │           ├── shrinkwrap-spi-1.2.6.jar  
│       │           ├── slf4j-api-1.7.25.jar  
│       │           ├── snappy-java-1.1.4.jar  
│       │           ├── spi-2.6.0.Final.jar  
│       │           ├── swagger-2.6.0.Final.jar  
│       │           ├── swagger-annotations-1.5.22.jar  
│       │           ├── thorntail-jdk-specific-2.jar  
│       │           ├── transactions-2.6.0.Final.jar  
│       │           ├── undertow-2.6.0.Final.jar  
│       │           ├── undertow-core-2.0.27.Final.jar  
│       │           ├── undertow-servlet-2.0.27.Final.jar  
│       │           ├── wildfly-common-1.5.1.Final.jar  
│       │           ├── xnio-api-3.3.8.Final.jar  
│       │           └── xnio-nio-3.3.8.Final.jar  
│       ├── valuation-service-0.4.0-SNAPSHOT-thorntail.jar  
│       ├── valuation-service-0.4.0-SNAPSHOT.war  
│       └── valuation-service-0.4.0-SNAPSHOT.war.original  
└── web-ui  
    ├── angular.json  
    ├── CHANGELOG.md  
    ├── CODE_OF_CONDUCT.md  
    ├── CONTRIBUTING.md  
    ├── DEV_DOCS.md  
    ├── Dockerfile  
    ├── e2e  
    │   ├── protractor.conf.js  
    │   ├── src  
    │   │   ├── app.e2e-spec.ts  
    │   │   └── app.po.ts  
    │   └── tsconfig.e2e.json  
    ├── karma.conf.js  
    ├── LICENSE  
    ├── nginx.default  
    ├── package.json  
    ├── package-lock.json  
    ├── protractor.conf.js  
    ├── README.md  
    ├── src  
    │   ├── app  
    │   │   ├── app.component.css  
    │   │   ├── app.component.html  
    │   │   ├── app.component.spec.ts  
    │   │   ├── app.component.ts  
    │   │   ├── app.init.ts  
    │   │   ├── app.module.ts  
    │   │   ├── app-routing.module.ts  
    │   │   ├── @core  
    │   │   │   ├── core.module.ts  
    │   │   │   ├── data  
    │   │   │   │   ├── country-order.service.ts  
    │   │   │   │   ├── data.module.ts  
    │   │   │   │   ├── earning.service.ts  
    │   │   │   │   ├── electricity.service.ts  
    │   │   │   │   ├── orders-chart.service.ts  
    │   │   │   │   ├── orders-profit-chart.service.ts  
    │   │   │   │   ├── periods.service.ts  
    │   │   │   │   ├── profit-bar-animation-chart.service.ts  
    │   │   │   │   ├── profit-chart.service.ts  
    │   │   │   │   ├── README.md  
    │   │   │   │   ├── security-cameras.service.ts  
    │   │   │   │   ├── smart-table.service.ts  
    │   │   │   │   ├── solar.service.ts  
    │   │   │   │   ├── stats-bar.service.ts  
    │   │   │   │   ├── stats-progress-bar.service.ts  
    │   │   │   │   ├── temperature-humidity.service.ts  
    │   │   │   │   ├── traffic-bar.service.ts  
    │   │   │   │   ├── traffic-chart.service.ts  
    │   │   │   │   ├── traffic-list.service.ts  
    │   │   │   │   ├── user-activity.service.ts  
    │   │   │   │   ├── users.service.ts  
    │   │   │   │   └── visitors-analytics.service.ts  
    │   │   │   ├── module-import-guard.ts  
    │   │   │   └── utils  
    │   │   │       ├── analytics.service.ts  
    │   │   │       ├── index.ts  
    │   │   │       ├── layout.service.ts  
    │   │   │       ├── player.service.ts  
    │   │   │       └── state.service.ts  
    │   │   ├── domain  
    │   │   │   ├── counterpartyService.ts  
    │   │   │   ├── instrumentStatisticsService.ts  
    │   │   │   ├── instrumentStatistics.ts  
    │   │   │   └── valuation.ts  
    │   │   ├── pages  
    │   │   │   ├── fi-dashboard  
    │   │   │   │   ├── fi-dashboard.component.html  
    │   │   │   │   ├── fi-dashboard.component.scss  
    │   │   │   │   ├── fi-dashboard.component.ts  
    │   │   │   │   ├── fi-dashboard.module.ts  
    │   │   │   │   ├── status-card  
    │   │   │   │   │   ├── status-card.component.scss  
    │   │   │   │   │   └── status-card.component.ts  
    │   │   │   │   ├── valuation-breakdown-currency  
    │   │   │   │   │   ├── currency-echarts.component.html  
    │   │   │   │   │   ├── currency-echarts.component.scss  
    │   │   │   │   │   └── currency-echarts-pie.component.ts  
    │   │   │   │   └── valuation-breakdown-instrument  
    │   │   │   │       ├── instrument-echarts.component.html  
    │   │   │   │       ├── instrument-echarts.component.scss  
    │   │   │   │       └── instrument-pie.component.ts  
    │   │   │   ├── pages.component.scss  
    │   │   │   ├── pages.component.ts  
    │   │   │   ├── pages-menu.ts  
    │   │   │   ├── pages.module.ts  
    │   │   │   └── pages-routing.module.ts  
    │   │   ├── services  
    │   │   │   └── keycloak  
    │   │   │       ├── keycloak.interceptor.service.ts  
    │   │   │       ├── keycloak.service.spec.ts  
    │   │   │       └── keycloak.service.ts  
    │   │   └── @theme  
    │   │       ├── components  
    │   │       │   ├── footer  
    │   │       │   │   ├── footer.component.scss  
    │   │       │   │   └── footer.component.ts  
    │   │       │   ├── header  
    │   │       │   │   ├── header.component.html  
    │   │       │   │   ├── header.component.scss  
    │   │       │   │   └── header.component.ts  
    │   │       │   ├── index.ts  
    │   │       │   ├── layout-direction-switcher  
    │   │       │   │   └── layout-direction-switcher.component.ts  
    │   │       │   ├── search-input  
    │   │       │   │   ├── search-input.component.scss  
    │   │       │   │   └── search-input.component.ts  
    │   │       │   ├── switcher  
    │   │       │   │   ├── switcher.component.scss  
    │   │       │   │   └── switcher.component.ts  
    │   │       │   ├── theme-settings  
    │   │       │   │   ├── theme-settings.component.scss  
    │   │       │   │   └── theme-settings.component.ts  
    │   │       │   ├── theme-switcher  
    │   │       │   │   ├── themes-switcher-list  
    │   │       │   │   │   ├── themes-switcher-list.component.ts  
    │   │       │   │   │   └── theme-switcher-list.component.scss  
    │   │       │   │   ├── theme-switcher.component.html  
    │   │       │   │   ├── theme-switcher.component.scss  
    │   │       │   │   └── theme-switcher.component.ts  
    │   │       │   └── toggle-settings-button  
    │   │       │       ├── toggle-settings-button.component.scss  
    │   │       │       └── toggle-settings-button.component.ts  
    │   │       ├── directives  
    │   │       ├── layouts  
    │   │       │   ├── index.ts  
    │   │       │   ├── one-column  
    │   │       │   │   ├── one-column.layout.scss  
    │   │       │   │   └── one-column.layout.ts  
    │   │       │   ├── sample  
    │   │       │   │   ├── sample.layout.scss  
    │   │       │   │   └── sample.layout.ts  
    │   │       │   ├── three-columns  
    │   │       │   │   ├── three-columns.layout.scss  
    │   │       │   │   └── three-columns.layout.ts  
    │   │       │   └── two-columns  
    │   │       │       ├── two-columns.layout.scss  
    │   │       │       └── two-columns.layout.ts  
    │   │       ├── pipes  
    │   │       │   ├── capitalize.pipe.ts  
    │   │       │   ├── eva-icons.pipe.ts  
    │   │       │   ├── index.ts  
    │   │       │   ├── number-with-commas.pipe.ts  
    │   │       │   ├── plural.pipe.ts  
    │   │       │   ├── round.pipe.ts  
    │   │       │   └── timing.pipe.ts  
    │   │       ├── styles  
    │   │       │   ├── bootstrap-rtl.scss  
    │   │       │   ├── font-size.scss  
    │   │       │   ├── pace.theme.scss  
    │   │       │   ├── styles.scss  
    │   │       │   ├── theme.corporate.ts  
    │   │       │   ├── theme.cosmic.ts  
    │   │       │   ├── theme.default.ts  
    │   │       │   └── themes.scss  
    │   │       └── theme.module.ts  
    │   ├── assets  
    │   │   ├── config  
    │   │   │   └── app-config.json  
    │   │   ├── data  
    │   │   │   └── news.json  
    │   │   ├── images  
    │   │   │   ├── alan.png  
    │   │   │   ├── camera1.jpg  
    │   │   │   ├── camera2.jpg  
    │   │   │   ├── camera3.jpg  
    │   │   │   ├── camera4.jpg  
    │   │   │   ├── cover1.jpg  
    │   │   │   ├── cover2.jpg  
    │   │   │   ├── cover3.jpg  
    │   │   │   ├── eva.png  
    │   │   │   ├── jack.png  
    │   │   │   ├── kate.png  
    │   │   │   ├── kitten-corporate.png  
    │   │   │   ├── kitten-cosmic.png  
    │   │   │   ├── kitten-default.png  
    │   │   │   ├── lee.png  
    │   │   │   ├── nick.png  
    │   │   │   ├── square_pattern_cosmic.svg  
    │   │   │   ├── square_pattern.svg  
    │   │   │   └── team.png  
    │   │   ├── leaflet-countries  
    │   │   │   └── countries.geo.json  
    │   │   ├── map  
    │   │   │   └── world.json  
    │   │   └── skins  
    │   │       └── lightgray  
    │   │           ├── content.inline.min.css  
    │   │           ├── content.min.css  
    │   │           ├── fonts  
    │   │           │   ├── tinymce.eot  
    │   │           │   ├── tinymce-small.eot  
    │   │           │   ├── tinymce-small.svg  
    │   │           │   ├── tinymce-small.ttf  
    │   │           │   ├── tinymce-small.woff  
    │   │           │   ├── tinymce.svg  
    │   │           │   ├── tinymce.ttf  
    │   │           │   └── tinymce.woff  
    │   │           ├── img  
    │   │           │   ├── anchor.gif  
    │   │           │   ├── loader.gif  
    │   │           │   ├── object.gif  
    │   │           │   └── trans.gif  
    │   │           ├── skin.ie7.min.css  
    │   │           └── skin.min.css  
    │   ├── browserslist  
    │   ├── environments  
    │   │   ├── dynamic-environment.ts  
    │   │   ├── environment.prod.ts  
    │   │   └── environment.ts  
    │   ├── favicon.ico  
    │   ├── favicon.png  
    │   ├── index.html  
    │   ├── karma.conf.js  
    │   ├── main.ts  
    │   ├── polyfills.ts  
    │   ├── styles.css  
    │   ├── test.ts  
    │   ├── tsconfig.app.json  
    │   ├── tsconfig.spec.json  
    │   ├── tslint.json  
    │   └── typings.d.ts  
    ├── tsconfig.json  
    └── tslint.json  
  
  
