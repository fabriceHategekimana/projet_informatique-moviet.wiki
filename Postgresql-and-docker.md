# Some remarks
* By building and running with docker-compose, the initialization for Postgresql is done only once (need source) meaning that if we change the `POSTGRES_USER` is the yml file, we wouldn't find it if we do not "reinit correctly". To fix this problem, we can prune volumes by using `docker volume prune`
* Name of a table cannot be `group` because this is used by SQL, same applies for other "keywords"
* Use `docker logs <db-container-name>` to see logs and more informations for debugging. You can also "enter" the docker container using `docker exec -it <container_name> bash` or `docker exec -it <container_name> psql -U <username>` for testing queries interactively etc.
* Make sure to have a space at between the `;` and the name of the table when doing queries.. `select * from group_table ;` for instance instead of `select * from group_table;`
 
> psql is a terminal-based front-end to PostgreSQL. It enables you to type in queries interactively, issue them to PostgreSQL, and see the query results. Alternatively, input can be from a file. In addition, it provides a number of meta-commands and various shell-like features to facilitate writing scripts and automating a wide variety of tasks.

More informations:
* [psql](https://www.postgresql.org/docs/9.3/app-psql.html)

# Useful commands
To prune all volumes (Note: by building and running with docker-compose, the initialization for Postgresql is done only once (need source) meaning that if we change the `POSTGRES_USER` is the yml file, we wouldn't find it if we do not "reinit correctly")
```bash
? docker volume prune
```
See logs
```bash
? docker logs <container_name>
```
Enter interactive mode with psql, you can use the commands in the Example section like `\l`, `\l+` to show all databases and connect to one with `\c <database>`. `\d` let you see the tables and you can use SQL queries on them. `\q` will quit.
```bash
? docker exec -it <db-container_name> psql -U <db-username>
```

**Note:** Make sure to have a space at between the `;` and the name of the table when doing queries.. `select * from group_table ;` for instance instead of `select * from group_table;`


# Example

```
zenchi@DESKTOP-D4I6SV6:~/projet_informatique-moviet(group-service-db)$ docker exec -it group-service-database psql -U group-service
psql (13.2 (Debian 13.2-1.pgdg100+1))
Type "help" for help.

group-service=# \l
                                            List of databases
     Name      |     Owner     | Encoding |  Collate   |   Ctype    |          Access privileges
---------------+---------------+----------+------------+------------+-------------------------------------
 group-service | group-service | UTF8     | en_US.utf8 | en_US.utf8 |
 postgres      | group-service | UTF8     | en_US.utf8 | en_US.utf8 |
 template0     | group-service | UTF8     | en_US.utf8 | en_US.utf8 | =c/"group-service"                 +
               |               |          |            |            | "group-service"=CTc/"group-service"
 template1     | group-service | UTF8     | en_US.utf8 | en_US.utf8 | =c/"group-service"                 +
               |               |          |            |            | "group-service"=CTc/"group-service"
(4 rows)

group-service=# \l+
                                                                              List of databases
     Name      |     Owner     | Encoding |  Collate   |   Ctype    |          Access privileges          |  Size   | Tablespace |                Description
---------------+---------------+----------+------------+------------+-------------------------------------+---------+------------+--------------------------------------------
 group-service | group-service | UTF8     | en_US.utf8 | en_US.utf8 |                                     | 7909 kB | pg_default |
 postgres      | group-service | UTF8     | en_US.utf8 | en_US.utf8 |                                     | 7877 kB | pg_default | default administrative connection database
 template0     | group-service | UTF8     | en_US.utf8 | en_US.utf8 | =c/"group-service"                 +| 7729 kB | pg_default | unmodifiable empty database
               |               |          |            |            | "group-service"=CTc/"group-service" |         |            |
 template1     | group-service | UTF8     | en_US.utf8 | en_US.utf8 | =c/"group-service"                 +| 7729 kB | pg_default | default template for new databases
               |               |          |            |            | "group-service"=CTc/"group-service" |         |            |
(4 rows)

group-service=# \d
              List of relations
 Schema |    Name     | Type  |     Owner
--------+-------------+-------+---------------
 public | group_table | table | group-service
(1 row)

group-service=# \c postgres
You are now connected to database "postgres" as user "group-service".
postgres=# \d
Did not find any relations.
postgres=# \c group-service
You are now connected to database "group-service" as user "group-service".
group-service=# select * from group_table ;
 id |  name
----+---------
 1  | erwan
 2  | mohsen
 3  | ethan
 42 | raphael
(4 rows)

group-service=# select name from group_table ;
  name
---------
 erwan
 mohsen
 ethan
 raphael
(4 rows)

group-service=#
```

And use `\q` to quit.

# Resources
## Youtube videos/playlists in English
* [PostgreSQL and Docker - getting started](https://youtu.be/A8dErdDMqb0)