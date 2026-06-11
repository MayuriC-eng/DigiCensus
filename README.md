# DigiCensus

## Overview

DigiCensus is a web-based census management system developed using Java, JSP, Servlets, HTML, CSS, and MySQL. The system digitizes the process of collecting, managing, and analyzing citizen survey data through a centralized platform.

## Features

### Admin Module

* Secure Admin Login
* Add and Manage Enumerators
* Approve/Disapprove Enumerator Registrations
* View Citizen Records
* View Survey Data
* Monitor Census Activities

### Enumerator Module

* Enumerator Registration and Login
* Update Profile Information
* Conduct Surveys
* Submit Citizen Data
* View Assigned Survey Records

### Citizen/User Module

* User Registration and Login
* Participate in Surveys
* View Submitted Information
* Update Personal Details

## Technologies Used

* Java
* JSP & Servlets
* HTML, CSS, JavaScript
* MySQL Database
* Apache Tomcat Server
* Eclipse IDE

## Project Structure

```text
DigiCensus/
├── src/
│   ├── ConnectionDB.java
│   ├── Admin Modules
│   ├── Enumerator Modules
│   └── User Modules
├── WebContent/
│   ├── HTML Pages
│   ├── JSP Pages
│   ├── WEB-INF/
│   └── META-INF/
└── build/
```

## Installation

1. Clone the repository:

```bash
git clone https://github.com/MayuriC-eng/DigiCensus.git
```

2. Import the project into Eclipse.

3. Configure Apache Tomcat Server.

4. Create a MySQL database and update database credentials in:

```java
ConnectionDB.java
```

5. Run the project on Tomcat Server.

## Future Enhancements

* Aadhaar Verification Integration
* Data Analytics Dashboard
* Mobile Application Support
* Report Generation
* Role-Based Access Control Enhancements

## Author

**Mayuri Chavan**

Bachelor of Engineering (Computer Engineering)

## License

This project is developed for educational and academic purposes.
