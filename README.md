# Personal Finance Tracker

A web-based personal finance management application built with **Java Servlets**, **JSP**, **DAO/DTO architecture**, and **PostgreSQL**. It allows users to register, log in, track income and expenses, set budgets, and view transaction history.

## Tech Stack
* **Backend:** Java, Jakarta/Java Servlets, JDBC (DAO/DTO Pattern)
* **Frontend:** JSP, HTML
* **Database:** PostgreSQL
* **Server / Config:** Apache Tomcat, `web.xml`

## Local Setup & Configuration
1. Create a PostgreSQL database for the application.
2. Open `WEB-INF/web.xml` and update the database URL, username, and `YOUR_DB_PASSWORD` in the `<context-param>` entries (do not commit real passwords to GitHub).
3. Deploy the project folder/WAR to **Apache Tomcat** and start the server.
4. Open the application in your browser via your Tomcat context path (e.g., `http://localhost:8085/PersonalFinanceTracker`).
