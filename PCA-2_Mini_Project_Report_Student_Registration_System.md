# PCA-2 MINI PROJECT REPORT
## STUDENT REGISTRATION SYSTEM
*(Web Technology Mini Project Report)*  
**B.Tech Information Technology**

**Submitted by:**  
Arghya Mondal  
Class Roll No – 24/IT/051  
University Roll No – 10300224051  
Department – Information Technology  
Semester – Semester V (Academic Year: 2026–2027)  
Course Instructor – Bidyut Das  
Institution – Haldia Institute of Technology

**Project Links:**  
Live Website URL: ``
GitHub Repository: ``

---

### 1. Abstract and Introduction
The **Student Registration System** is a web-based application developed to simplify and digitize the student course and semester registration process. It allows a student to enter personal details, academic credentials, contact information, select a department and course/semester, and submit a registration request through a single online form.

The application is built with **Java Servlets** and **JavaServer Pages (JSP)** for server-side processing, **JDBC** for database connectivity, and **PostgreSQL** for storing course/department details and student registration records. **HTML5**, **CSS3**, and **JavaScript** are used for the user interface and client-side form validation. The application runs on **Apache Tomcat 10.1**.

Many educational institutions and departments still collect student registration data using paper forms or spreadsheets, which leads to duplicate entries, manual data entry errors, missed seat limits, and slow retrieval of student records. This project replaces that manual process with a centralized web form backed by a relational database. The system validates the entered data, checks seat availability for the selected department/course, verifies duplicate email or roll numbers, calculates applicable semester/registration fees, saves the registration, generates a unique registration ID, and displays a confirmation slip.

---

### 2. Objectives and Scope

**Objectives**
* To develop a web-based student registration application using JSP, Java Servlets, JDBC, and PostgreSQL.
* To collect student personal details, academic background, department, semester, and contact details through an online registration form.
* To validate student registration data on both the client side (JavaScript) and the server side (Java Servlet).
* To check available seat capacity for the chosen department/course and prevent duplicate registrations.
* To calculate total registration and tuition fees automatically based on the selected program.
* To store student records in PostgreSQL, generate a unique registration ID, and retrieve registration details by ID.
* To containerize and deploy the application online using GitHub, Docker, and Render.

**Scope**
The system is designed for a single institution (such as Haldia Institute of Technology) managing multiple academic departments. It covers registration entry, data validation, seat availability checking, fee calculation, database storage, confirmation slip generation, and record retrieval. Student login portals, online fee payment gateways, automated email/SMS alerts, and an administrator dashboard are outside the scope of this version and are listed under future enhancements.

---

### 3. Technologies and System Requirements

The application uses a standard Java web stack that can run smoothly on a student laptop.

| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Frontend** | HTML5 | Structure of the registration form and confirmation pages |
| **Frontend** | CSS3 | Layout, typography, and responsive styling |
| **Frontend** | JavaScript | Client-side validation of email, phone, date of birth, and marks |
| **Frontend** | JSP | Dynamic pages: registration form (`register.jsp`) and confirmation page (`confirmation.jsp`) |
| **Backend** | Java, Java Servlets | Receive form parameters, validate inputs, and process registration logic |
| **Backend** | JDBC | Connect Java code to PostgreSQL and execute parameterized SQL queries |
| **Database** | PostgreSQL | Permanent relational storage of departments/courses and student registrations |
| **Server** | Apache Tomcat 10.1 | Servlet container that compiles JSPs and runs Servlets (Jakarta EE) |
| **Build Tool** | Apache Maven | Manages project dependencies and builds the deployable `.war` archive |
| **Tools** | VS Code, Git & GitHub | Code editing, version control, and source code hosting |
| **Deployment** | Docker and Render | Containerizing the Tomcat environment and hosting the application online |

**Role of JSP and PostgreSQL**  
JSP pages combine HTML markup with Java code and are compiled into Servlets by Apache Tomcat at runtime. In this project, JSP renders the student registration form, displays validation error messages sent by the Servlet, and generates the final registration confirmation slip. PostgreSQL is an open-source relational database that stores department/course capacities and student records in related tables, enforcing data integrity through primary keys, foreign keys, unique constraints, and check rules.

* **Hardware Requirements:** Computer or laptop with at least 4 GB RAM, 2 GB free disk space, and an active internet connection.
* **Software Requirements:** Windows, Linux, or macOS; JDK 17, Apache Maven, Apache Tomcat 10.1, and PostgreSQL; Visual Studio Code; Google Chrome or any modern web browser; Git and GitHub; Docker and a Render account for deployment.

---

### 4. System Analysis

**Existing System**  
In the traditional manual method, students fill out printed registration forms or submit data via unvalidated spreadsheets. Administrative staff must manually verify eligibility, check seat limits per department, calculate semester fees by hand, and search through physical files or multiple sheets to locate a student's record. This often results in duplicate entries, calculation errors, seat over-allocation, and lost records.

**Proposed System**  
The proposed system provides a single, unified online registration form. JavaScript performs immediate browser-level checks, while the Java Servlet enforces strict server-side validation, checks seat availability and duplicate entries in PostgreSQL, calculates the exact fee, and saves the record within a single database transaction. Every student receives a unique registration ID for instant record retrieval.

**Functional Requirements**
* Accept student full name, gender, date of birth, email, phone number, address, previous qualification percentage, department/course, and semester.
* Validate all submitted fields and display clear, user-friendly error messages for invalid or missing inputs.
* Prevent duplicate registrations using the same email address or university/board roll number.
* Check whether seats are available in the selected department before confirming registration.
* Calculate total registration/semester fees, save the student record, and generate a unique registration reference ID.
* Display a formatted confirmation slip and allow retrieval of registration details using the registration ID.

**Non-Functional Requirements**
* The student must meet the minimum age criteria (at least 17 years old) and minimum qualifying marks (45% or above).
* All database operations must use `PreparedStatement` to prevent SQL injection attacks.
* Seat availability verification and student record insertion must execute inside a single atomic database transaction to prevent race conditions.

---

### 5. System Design

The application follows a **three-tier architecture**, separating presentation, business logic, and data storage so the codebase remains modular and easy to maintain.

| Tier | Components | Responsibility |
| :--- | :--- | :--- |
| **Presentation Layer** | HTML5, CSS3, JavaScript, JSP | Displays the registration form and confirmation slip; performs client-side validation |
| **Application Layer** | Java Servlets, JDBC | Validates inputs, checks seat limits & duplicates, computes fees, and runs SQL queries |
| **Database Layer** | PostgreSQL | Stores departments/courses and student registration records in `student_reg_db` |

**Workflow**
1. The student opens the application URL and the registration form (`register.jsp`) is displayed.
2. The student fills in personal, academic, and course selection details.
3. JavaScript (`validate.js`) performs client-side validation on email format, 10-digit phone number, date of birth, and percentage.
4. The form data is submitted to `RegistrationServlet` via the HTTP `POST` method.
5. `RegistrationServlet` re-validates all submitted parameters on the server side.
6. JDBC establishes a connection to the PostgreSQL database (`student_reg_db`).
7. The system locks the selected department row, checks remaining seat capacity, and verifies that the email is not already registered.
8. If eligible and seats are available, the total fee is calculated and the record is inserted into the `students` table.
9. A unique registration ID (e.g., `REG-IT-2026-4821`) is generated.
10. The registration confirmation slip (`confirmation.jsp`) is displayed to the student.

---

### 6. Database Design

The PostgreSQL database `student_reg_db` contains two tables: `departments` and `students`. The `departments` table stores the academic programs offered by the institution, their semester fees, and total seat capacity, while the `students` table stores every registered student.

**Relationship**  
The two tables share a **one-to-many relationship**. One department can have many registered students, while each student registration belongs to a single department. This is enforced using the foreign key `students.department_id` referencing `departments.id`.

**Table 1: `departments`**

| Field | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | Primary Key | Unique ID of the department/course |
| `dept_code` | `VARCHAR(15)` | Not null, unique | Short code (e.g., `IT`, `CSE`, `ECE`) |
| `dept_name` | `VARCHAR(100)` | Not null, unique | Full name of the department |
| `semester_fee` | `NUMERIC(10,2)` | Not null, greater than 0 | Registration and semester fee for the program |
| `total_seats` | `INT` | Not null, 0 or more | Maximum intake capacity of the department |

**Table 2: `students`**

| Field | Data Type | Constraint | Description |
| :--- | :--- | :--- | :--- |
| `id` | `SERIAL` | Primary Key | Internal unique row ID |
| `registration_id` | `VARCHAR(25)` | Not null, unique | Public registration ID shown to the student |
| `full_name` | `VARCHAR(100)` | Not null | Full name of the student |
| `gender` | `VARCHAR(15)` | Not null | Gender (`Male`, `Female`, `Other`) |
| `dob` | `DATE` | Not null | Date of birth |
| `email` | `VARCHAR(100)` | Not null, unique | Student email address |
| `phone` | `VARCHAR(15)` | Not null | 10-digit mobile number |
| `address` | `TEXT` | Not null | Permanent residential address |
| `prev_percentage` | `NUMERIC(5,2)` | Not null, 0 to 100 | Percentage scored in qualifying examination |
| `semester` | `INT` | Not null, 1 to 8 | Semester applying for |
| `department_id` | `INT` | Foreign Key -> `departments(id)` | Selected department |
| `total_fee` | `NUMERIC(12,2)` | Not null, 0 or more | Calculated fee amount |
| `reg_status` | `VARCHAR(20)` | Default `'REGISTERED'` | Status (`REGISTERED` or `CANCELLED`) |
| `registered_at` | `TIMESTAMP` | Default `CURRENT_TIMESTAMP` | Timestamp of registration |

---

### 7. Implementation

The project is organized as a Maven WAR web application with Java classes under `src/main/java/com/college/` and web assets under `src/main/webapp/`.

---

### 8. Eligibility, Fee Calculation, and Seat Availability Logic

* Minimum age required: 17 years
* Minimum qualifying marks required: 45.00%
* Available seats = `total_seats - enrolled_students` (where `reg_status = 'REGISTERED'`)

---

### 9. Testing

All major flows—form rendering, validation, duplicate email rejection, seat availability checking, database insertion, and confirmation display—are covered by the test plan.

---

### 10. Deployment

The application can be built with Maven into a `.war` archive and deployed to Apache Tomcat 10.1 locally or containerized with Docker for hosting on Render with PostgreSQL.

---

### 11. Advantages and Limitations

* **Advantages:** Automated seat & duplicate checks, consistent server/client validation, parameterized SQL queries, and unique registration IDs.
* **Limitations:** No student login portal, online payment gateway, or admin UI in this initial version.

---

### 12. Future Enhancements

* Student authentication & slip download portal
* Online fee payment integration
* Automated email confirmation
* Admin dashboard & document upload

---

### 13. Conclusion

The **Student Registration System** demonstrates a complete three-tier Java web application using JSP, Servlets, JDBC, and PostgreSQL.

---

### 14. References

1. Oracle Java Documentation – `https://docs.oracle.com/en/java/`
2. Apache Tomcat 10.1 Documentation – `https://tomcat.apache.org/tomcat-10.1-doc/`
3. PostgreSQL Documentation – `https://www.postgresql.org/docs/`
4. MDN Web Docs – `https://developer.mozilla.org/`
5. Apache Maven Guides – `https://maven.apache.org/guides/`
6. Docker Documentation – `https://docs.docker.com/`
7. Render Documentation – `https://render.com/docs`
