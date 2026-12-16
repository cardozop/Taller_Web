# Taller_Web – Automotive Workshop Management System

A Java-based web application developed to support the management and administrative operations of an automotive workshop.

This project was developed as part of my Software Engineering studies at Universidad Columbia del Paraguay.

## Overview

Taller_Web is a web-based system designed to centralize workshop information and simplify everyday administrative tasks through a structured interface connected to a relational database.

The application includes management modules for workshop records, user access, and report generation.

## Features

- **User authentication:** Login system and session management.
- **Vehicle management:** Register and manage vehicle records.
- **Staff management:** Maintain employee information.
- **Item management:** Manage workshop items and related records.
- **Reference data management:** Maintain item types and other reference information.
- **PDF reports:** Generate reports using JasperReports.
- **Database integration:** Store and retrieve information using MySQL.
- **User interface:** Responsive styling, navigation, and dark mode.
## Screenshots

### Login
![Login Screen](screenshots/login.png)

### Main Dashboard
![Main Dashboard](screenshots/dashboard.png)

### Vehicle Management
![Vehicle Management](screenshots/vehicles.png)

### PDF Reports
![PDF Reports](screenshots/reports.png)
## Technologies

| Technology | Purpose |
|---|---|
| Java 8 | Backend development |
| JSP | Dynamic web pages |
| HTML5 / CSS3 | User interface |
| JavaScript / jQuery | Frontend interactions |
| MySQL 8 | Relational database |
| JDBC | Database connectivity |
| JasperReports 6.20.6 | PDF report generation |
| Apache Ant | Project build automation |
| GlassFish 4.1 | Application server |
| NetBeans | Development environment |

## Project Structure

```text
Taller_Web/
├── jasper-deps/       # JasperReports dependency configuration
├── nbproject/         # NetBeans project configuration
├── src/
│   └── java/prgs/     # Java source code
├── web/
│   ├── WEB-INF/
│   │   └── lib/       # Application libraries
│   ├── estetica/      # CSS stylesheets
│   ├── graficos/      # Images and visual resources
│   ├── js/            # JavaScript files
│   └── reportes/      # JasperReports templates
├── FRT2026.sql        # Database initialization script
├── build.xml          # Ant build configuration
└── JASPERREPORTS.md   # JasperReports setup documentation
```

## Requirements

- Java Development Kit (JDK) 8
- Apache NetBeans
- GlassFish 4.1
- MySQL Server 8.0
- MySQL Connector/J 8.0.33

## Setup and Installation

### 1. Clone the repository

```bash
git clone https://github.com/cardozop/Taller_Web.git
cd Taller_Web
```

### 2. Configure the database

Create the `FRT2026` database and execute the provided `FRT2026.sql` script in MySQL.

### 3. Configure database credentials

Create a local configuration file in your home directory:

```text
~/.tallerw-db.properties
```

Add your local MySQL connection settings:

```properties
db.url=jdbc:mysql://localhost:3306/FRT2026?sslMode=DISABLED&allowPublicKeyRetrieval=true
db.user=root
db.password=YOUR_LOCAL_PASSWORD
```

Replace the example password with your own local MySQL password.

**Important:** This configuration file is local and should never be committed to the repository.

### 4. Open the project

Open the project in NetBeans and configure GlassFish 4.1 as the application server.

### 5. Build and deploy

Use NetBeans to run **Clean and Build**, then deploy the application to GlassFish.

For additional JasperReports configuration details, see [JASPERREPORTS.md](JASPERREPORTS.md).

## Security

- Database credentials are stored outside the repository.
- Local IDE configuration and generated build files are excluded through `.gitignore`.
- Use your own database credentials and test data when installing the application.

## Project Status

Academic project. Developed as part of my university coursework and maintained as a portfolio project.

## Author

**Andrea Liset Cardozo Paredes**

Computer Engineering Student  
Universidad Columbia del Paraguay

- GitHub: [@cardozop](https://github.com/cardozop)
- Location: Luque, Paraguay
