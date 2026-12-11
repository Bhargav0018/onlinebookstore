# 📚 Online Book Store

An Online Book Store web application developed using **Java, JSP, Servlets, JDBC, and MySQL**. The application allows customers to browse books, search for books, manage their shopping cart, place orders, and track their purchases.

It also includes a separate Admin Panel to manage books, customers, and orders.

## 🚀 Features

### 👤 User Module
- User Registration and Login
- Browse Available Books
- Search Books by Title, Author, or Category
- View Book Details
- Add Books to Shopping Cart
- Update Cart Quantity
- Remove Books from Cart
- Add and Remove Wishlist Items
- Checkout and Place Orders
- View Order History
- Track Order Status
- User Dashboard and Profile

### 🔐 Admin Module
- Admin Login
- Admin Dashboard
- Add New Books
- Edit Book Details
- Delete Books
- View All Books
- Manage Customer Orders
- Update Order Status
- View Registered Users

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend Development |
| JSP | Dynamic Web Pages |
| Servlets | Request Handling |
| JDBC | Database Connectivity |
| MySQL | Database |
| HTML5 | Frontend Structure |
| CSS3 | Styling |
| Apache Tomcat | Web Server |
| MySQL Connector/J | Database Driver |

## 📂 Project Structure

```text
Online_Book_Store/
│
├── META-INF/
│
├── WEB-INF/
│   ├── classes/
│   │   └── com/bookstore/
│   │       ├── servlet/
│   │       │   ├── LoginServlet.java
│   │       │   ├── RegisterServlet.java
│   │       │   ├── BookServlet.java
│   │       │   ├── CartServlet.java
│   │       │   ├── CheckoutServlet.java
│   │       │   ├── WishlistServlet.java
│   │       │   ├── SearchServlet.java
│   │       │   └── ...
│   │       │
│   │       └── util/
│   │           └── DBConnection.java
│   │
│   └── lib/
│       └── mysql-connector-j.jar
│
├── index.jsp
├── login.jsp
├── register.jsp
├── books.jsp
├── cart.jsp
├── checkout.jsp
├── wishlist.jsp
├── my_orders.jsp
│
├── admin_login.jsp
├── admin_dashboard.jsp
├── admin_books.jsp
├── admin_orders.jsp
└── ...
```

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone YOUR_REPOSITORY_URL
```

### 2. Install Required Software

- JDK 11 or later
- Apache Tomcat 10 or later
- MySQL Server
- Eclipse IDE or IntelliJ IDEA

### 3. Create MySQL Database

Open MySQL Workbench and create the database:

```sql
CREATE DATABASE online_book_store;
```

Create the required tables according to the SQL queries used in the application.

### 4. Configure Database Connection

Open `DBConnection.java` and update your MySQL credentials:

```java
private static final String URL =
"jdbc:mysql://localhost:3306/online_book_store";

private static final String USER = "root";

private static final String PASSWORD = "your_password";
```

**Important:** Never upload your actual database password to GitHub.

### 5. Deploy the Application

1. Open Apache Tomcat.
2. Deploy the `Online_Book_Store.war` file.
3. Start the Tomcat server.
4. Open your browser.

### 6. Run the Application

```text
http://localhost:8080/Online_Book_Store/
```

## 🎯 Project Objective

The main objective of this project is to develop an online platform where users can purchase books conveniently while providing administrators with an efficient system to manage books, customers, and orders.

## 👨‍💻 Author

Developed as a Java Web Development Project.

---

⭐ If you find this project useful, consider giving it a star!
