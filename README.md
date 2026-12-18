# Murach chapter 13: email list with JPA and a connection pool

Java 17, Jakarta Servlet 6 / JSP, Hibernate (JPA), HikariCP, PostgreSQL.

- `/` : join the email list
- `/sqlGateway` : run JPQL statements

## Database

Run `database/init.sql` once. It uses the same `users` table as the chapter 12 project.

Environment variables:

| Name | Example |
|------|---------|
| `DB_URL` | `jdbc:postgresql://host:5432/dbname` |
| `DB_USER` | `postgres` |
| `DB_PASSWORD` | your password |

The pool size is set in `src/main/resources/META-INF/persistence.xml`.

## Build and run

    mvn clean package

Deploy `target/ch13.war` to Tomcat 10.1 or later, or build the `Dockerfile` (port 8080).

Note: the Database Gateway lets any visitor change or delete data. It is for the exercise only.
