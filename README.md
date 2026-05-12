
# 🚕 Cab Booking System

[![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)](https://www.java.com/)
[![JSP](https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white)](https://www.oracle.com/java/technologies/jspt.html)
[![Servlet](https://img.shields.io/badge/Servlet-007396?style=for-the-badge&logo=java&logoColor=white)](https://www.oracle.com/java/technologies/java-ee-servlet.html)
[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![HTML5](https://img.shields.io/badge/HTML5-E34F26?style=for-the-badge&logo=html5&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/HTML)
[![CSS3](https://img.shields.io/badge/CSS3-1572B6?style=for-the-badge&logo=css3&logoColor=white)](https://developer.mozilla.org/en-US/docs/Web/CSS)
[![Apache Tomcat](https://img.shields.io/badge/Apache%20Tomcat-F8DC75?style=for-the-badge&logo=apache-tomcat&logoColor=black)](https://tomcat.apache.org/)
[![Eclipse](https://img.shields.io/badge/Eclipse-2C2255?style=for-the-badge&logo=eclipse&logoColor=white)](https://www.eclipse.org/)

---

## 📋 Project Overview

> **A fully functional Cab Booking System** built with JSP, Servlets, MySQL, and Java. This system provides a seamless ride-booking experience with dedicated portals for **Users**, **Drivers**, and **Admin**.

The system streamlines the entire cab booking process - from ride request to driver assignment, ensuring efficient ride management.

---

## ✨ Features at a Glance

| Module | Key Features |
|--------|--------------|
| 👤 **User** | • User Registration & Login<br>• Book Cabs Instantly<br>• View Booking Status<br>• Track Ride History |
| 👨‍✈️ **Driver** | • Secure Driver Login<br>• View Assigned Rides<br>• Accept/Reject Ride Requests<br>• Manage Ride Status |
| 👑 **Admin** | • Admin Dashboard<br>• View All Users & Drivers<br>• Manage Booking Requests<br>• Assign Drivers to Users<br>• Complete Control Panel |

---

## 🚀 Workflow Diagram

```mermaid
flowchart LR
    A[User Logs In] --> B[Books a Cab]
    B --> C[Request Sent to Admin]
    C --> D[Admin Reviews Request]
    D --> E[Admin Assigns Driver]
    E --> F[Driver Accepts Ride]
    F --> G[Ride Completed]
