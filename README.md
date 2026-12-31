\# Online Examination System



A Java-based web application that allows students to register,

attempt online examinations and view their results. Administrators

can manage questions, students and examination results.



\## Technologies Used



\- Java 21

\- JSP and Jakarta Servlets

\- JDBC

\- MySQL

\- Apache Tomcat 10.0.27

\- HTML, CSS and JavaScript

\- jBCrypt for password hashing



\## Student Features



\- Student registration and login

\- Student dashboard

\- Online examination

\- Automatic score calculation

\- Examination result history

\- Logout



\## Admin Features



\- Admin login and dashboard

\- Add, view, edit and delete questions

\- View registered students

\- View examination results

\- Logout



\## Database Setup



1\. Open MySQL Workbench.

2\. Open and execute `database.sql`.

3\. Configure MySQL port `3307`.

4\. Create the `EXAM\_DB\_PASSWORD` environment variable with

&#x20;  your local MySQL password.

5\. Restart Eclipse after configuring the variable.



\## Run the Project



1\. Install Java 21, MySQL and Apache Tomcat 10.

2\. Import the project into Eclipse as a Dynamic Web Project.

3\. Configure Apache Tomcat.

4\. Run the project on the server.

5\. Open the student registration or admin login page.



\## Libraries



\- MySQL JDBC Connector

\- jBCrypt



Both JAR files are included in `src/main/webapp/WEB-INF/lib`.



\## Security Notes



\- New student passwords are stored using BCrypt hashing.

\- Never commit real database passwords to GitHub.

\- Existing legacy student accounts may require migration.

\- Fresh installation and database initialization should be verified.



\## Future Enhancements



\- Examination timer

\- Improved password validation

\- Role-based access control

\- Result analytics



\## Project Type



Academic Mini Project

