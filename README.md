# Ecommerce — Spring Boot Backend

Backend service for the Ecommerce application.

## Tech stack

- Java 17
- Spring Boot
- Spring Web MVC
- Spring Data JPA
- PostgreSQL
- Spring Security
- JWT
- Bean Validation

## Getting started

### Prerequisites

- Java 17
- Maven
- PostgreSQL

### Run locally

1. Create a local PostgreSQL database.
2. Supply the database and application configuration through local environment variables or an untracked configuration file.
3. Start the application:

```bash
./mvnw spring-boot:run
```

On Windows:

```powershell
.\mvnw.cmd spring-boot:run
```

### Test

```bash
./mvnw test
```

## Related repository

- [Ecommerce frontend](https://github.com/PAVANVSAI/ecommerce-frontend)

## Security

Never commit database credentials, JWT secrets, or other private configuration. Use local development values outside version control.
