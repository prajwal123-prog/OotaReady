# 🍽️ OotaReady – Full-Stack Food Delivery Web Application

OotaReady is a full-stack food delivery web application developed using Java. It provides customers with a platform to explore restaurants, browse food menus, add items to their cart, place orders, and manage their ordering activities.

The application also includes a dedicated admin panel that allows administrators to manage restaurants, food menus, orders, and customers.

## 📌 Project Overview

OotaReady aims to provide a convenient online food ordering experience through a user-friendly interface and a Java-based backend.

The application follows a layered architecture to separate application logic, database operations, and presentation responsibilities.

## ✨ Features

### 👤 Customer Module

- User registration and login.
- Forgot password functionality.
- Browse available restaurants.
- Explore restaurant menus and food items.
- Discover popular food items.
- View food descriptions and prices.
- Add food items to the shopping cart.
- Increase or decrease item quantities.
- Review cart details before checkout.
- Select delivery addresses.
- Proceed with checkout and place orders.
- View order details and previous orders.
- Manage profile information.

### 🛠️ Admin Module

- Dedicated admin dashboard.
- Manage restaurant information.
- Add and update restaurants.
- Activate or deactivate restaurant listings.
- Manage restaurant food menus.
- Add and update food items.
- Manage food item availability.
- View and manage customer orders.
- Update order statuses.
- View and manage customer information.

## 💻 Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend application development |
| JSP | Dynamic web pages |
| Servlets | Request handling and application control |
| JDBC | Database connectivity |
| MySQL | Relational database |
| HTML | Web page structure |
| CSS | Styling and layout |
| JavaScript | Client-side interactions |
| Apache Tomcat | Web application server |
| Eclipse IDE | Development environment |

## 🏗️ Project Architecture

The application follows a layered architecture:

- **Controllers:** Handle incoming HTTP requests and application flow.
- **DAO Interfaces:** Define database operation contracts.
- **DAO Implementations:** Implement database operations using JDBC.
- **Model Classes:** Represent application entities and data.
- **Utility Classes:** Handle common operations such as database connectivity.
- **JSP Pages:** Display dynamic content to users.
- **CSS and JavaScript:** Manage the user interface and client-side interactions.

### Application Flow

Browser → JSP Pages → Servlets → DAO Layer → MySQL Database

## 🗄️ Database

- Database: MySQL
- Database name: `fooddy`
- Database connectivity: JDBC

The database stores application information related to users, restaurants, menus, carts, addresses, and orders.

## ⚙️ Prerequisites

Before running the project, make sure you have installed:

- Java Development Kit (JDK)
- Eclipse IDE for Enterprise Java and Web Developers
- Apache Tomcat 10.1 or compatible version
- MySQL Server
- MySQL Workbench

## 🚀 How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/prajwal123-prog/OotaReady.git
   ```

2. Open Eclipse IDE.

3. Import the project into Eclipse as an existing project.

4. Configure Apache Tomcat in Eclipse.

5. Create the MySQL database named `fooddy`.

6. Configure the database connection details in the project's database connection utility class.

7. Ensure the required database tables are created.

8. Add the project to the Tomcat server.

9. Start the Tomcat server.

10. Open the application in your browser using the local Tomcat URL.

## 🎯 Learning Outcomes

Developing OotaReady provided practical experience in:

- Java web application development.
- JSP and Servlet-based application development.
- JDBC and MySQL database integration.
- Implementing CRUD operations.
- Session management and authentication.
- Role-based access and admin functionality.
- Building dynamic and interactive web pages.
- Organizing code using a layered architecture.

## 👨‍💻 Developer

**Prajwal P P**

Java Full-Stack Developer | Computer Science Engineering Graduate

- GitHub: [prajwal123-prog](https://github.com/prajwal123-prog)
- LinkedIn: [Connect with me](https://www.linkedin.com/in/prajwal-k28p08/)

---

⭐ If you find this project interesting, feel free to explore the repository!

**OotaReady – Bringing food ordering online.**
