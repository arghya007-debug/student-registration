# Student Registration System

A modern Java Servlet and JSP-based student registration application with PostgreSQL database integration.

## Live Application

**Live Website:** https://student-registration-ve1v.onrender.com

**Hosting Platform:** [Render](https://render.com/)

**GitHub Repository:** https://github.com/arghya007-debug/student-registration

## Technology Stack

| Technology | Version |
|---|---|
| Java | 25 |
| Apache Tomcat | 11 |
| Jakarta Servlet | 6.1 |
| PostgreSQL | Neon |
| PostgreSQL JDBC | 42.7.15 |
| Apache Maven | 3.10.2+ |
| HTML, CSS, JavaScript | Frontend |

## Features

- Student registration form
- Client-side form validation
- Server-side validation using Java Servlets
- PostgreSQL database integration
- Department selection
- Registration confirmation page
- Duplicate email prevention
- Department capacity validation
- Responsive user interface

## Project Structure

```text
student-registration/
├── Dockerfile
├── pom.xml
├── .gitignore
├── sql/
│   ├── schema.sql
│   └── queries.sql
└── src/
    └── main/
        ├── java/
        │   └── com/college/
        │       ├── servlet/
        │       └── util/
        └── webapp/
            ├── WEB-INF/
            ├── register.jsp
            ├── confirmation.jsp
            ├── style.css
            └── validate.js
```

## Database Configuration

The application uses PostgreSQL hosted on Neon.

Configure these environment variables:

- `DB_URL`
- `DB_USER`
- `DB_PASSWORD`

Never commit database credentials to GitHub.

## Running Locally

**Requirements:**
- JDK 25
- Apache Maven 3.10+
- Apache Tomcat 11
- PostgreSQL

Build the application:

```bash
mvn clean package
```

Run the application using Tomcat 11 and open:

```text
http://localhost:8080/
```

## Deployment

The application is deployed using:

- **GitHub:** Source code management
- **Render:** Docker-based application hosting
- **Neon:** Cloud PostgreSQL database

## Author

Student Registration System — Academic Mini Project.

## License

This project is intended for educational and academic purposes.
