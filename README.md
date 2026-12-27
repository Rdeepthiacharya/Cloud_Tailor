# 🧵 Cloud Tailor

<table>
<tr>
<td width="180">
<img src="WebContent/img/logot.png" width="160"/>
</td>

<td width="900" align="center">
<h1>Threaded Heavens</h1>
<h3><em>Fashion, Customization, and Upcycling</em></h3>
</td>
</tr>
</table>

<p align="center">
  <img src="https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java"/> &nbsp;&nbsp;&nbsp;
  <img src="https://img.shields.io/badge/JSP-007396?style=for-the-badge&logo=java&logoColor=white" alt="JSP"/> &nbsp;&nbsp;&nbsp;
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="MySQL"/> &nbsp;&nbsp;&nbsp;
  <img src="https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge" alt="License"/>
</p>


## 📝 Project Introduction

Cloud Tailor is a web-based clothing shopping and customization platform developed as the Threaded Heavens website. It combines online apparel shopping with personalized clothing options, allowing users to browse collections, manage their accounts and shopping carts, place orders, and request custom designs.

The application also provides automated email confirmations for regular product orders and an administration panel for managing products, custom orders, dispatch operations, and customer feedback.
<br><br>


## 📸 Screenshots

A glimpse into the Cloud Tailor web application interface.

| Home Page | Custom Designs Page |
|:---------:|:-------------------:|
| <img src="WebContent/img/Home_Page.jpeg" width="500" height="560" alt="Home Page"> | <img src="WebContent/img/Customization_Page.jpeg" width="500" height="560" alt="Custom Designs Page"> |

| Customer Home Page | Ethnic Wear Collection |
|:------------------:|:----------------------:|
| <img src="WebContent/img/Customer_Home_Page.jpeg" width="500" height="420" alt="Customer Home Page"> | <img src="WebContent/img/Ethnic_Collection_Page.jpeg" width="500" height="420" alt="Ethnic Wear Collection"> |
<br>


## 📽️ Demo

Watch the complete application walkthrough, including product browsing, customization, cart management, order placement, and administration features.

🎥 [Watch the Cloud Tailor Demo](https://drive.google.com/file/d/1GYFkO6VeDsPongp1EnzRtZQMLww-pZE5/view?usp=sharing)
<br><br>


## 💡 Highlights

- **JSP-based application flow**: Uses dynamic JSP pages to handle page interactions and communicate directly with Java helper classes.
- **Custom clothing workflow**: Supports personalized clothing requests alongside regular product shopping.
- **JDBC database connectivity**: Connects JSP pages to the MySQL database through `Dbconnection.java`.
- **Automated email notifications**: Uses `SendMail.java` and Gmail SMTP to send confirmation details for regular product orders.
<br>

## ✨ Features

### 👤 Customer Experience

- **Account Management**: Create an account, log in, view profile details, and reset the password after signing in.
- **Product Shopping**: Browse **Casual Wear, Ethnic Wear, Party Wear, and Rental Dresses**, manage shopping cart items, and place orders.
- **Product Customization**: Create personalized clothing orders using new or upcycled materials.
- **Email Confirmation**: Receive an automated confirmation email after placing a regular product order.
- **Feedback & Ratings**: Submit feedback and ratings through the application.

### 🛠️ Administration Panel

- **Product Management**: Add new products and edit existing product details.
- **Order Management**: View and manage custom orders and dispatch customer orders.
- **Feedback Management**: View customer feedback and ratings.

<br>


## 🛠️ Tech Stack

- **Backend & Dynamic Pages**: Java, JSP
- **Database**: MySQL
- **Database Connectivity**: JDBC
- **Frontend**: HTML5, CSS3, JavaScript, jQuery
- **Web Server**: Apache Tomcat
- **Email Service**: Gmail SMTP
- **Database Tool**: SQLyog
<br><br>

## 📐 Architecture

The application follows a JSP-based web architecture in which dynamic JSP pages handle page flows and application operations while communicating with Java helper classes for database connectivity and email functionality.

```mermaid
flowchart TD
    A["Customer / Admin"] --> B["Web Browser"]
    B --> C["JSP Pages"]

    C --> D["Dbconnection.java"]
    D --> E["JDBC"]
    E --> F[("MySQL Database")]

    C --> G["SendMail.java"]
    G --> H["Gmail SMTP"]

    C --> B
```

### Architecture Components

| Component | Description |
|-----------|-------------|
| **User Interface & Application Flow** | JSP pages render the customer and administration interfaces and handle dynamic operations using JSP scriptlets, HTML, CSS, JavaScript, and jQuery. |
| **Database Connectivity** | `Dbconnection.java` manages JDBC connectivity between the JSP pages and the MySQL database. |
| **Database** | MySQL stores user accounts, products, orders, customization details, and feedback data. |
| **Email Service** | `SendMail.java` uses Gmail SMTP to send automated confirmation emails for regular product orders. |

<br>


## 📂 Project Structure

```text
Cloud_Tailor/
├── src/                         # Java source files
│   └── dbconnection/
│       ├── Dbconnection.java    # JDBC database connectivity
│       └── SendMail.java        # Email notification functionality
│
├── WebContent/              # Web application resources
│   ├── css/                 # Stylesheets
│   ├── images/              # Clothing and product images
│   ├── img/                 # Website assets and screenshots
│   ├── js/                  # JavaScript files
│   ├── META-INF/            # Web application metadata
│   ├── WEB-INF/             # Web application configuration and libraries
│   └── *.jsp                # Customer and admin JSP pages
│
├── .classpath               # Eclipse classpath configuration
├── .project                 # Eclipse project configuration
└── ct.sql                   # MySQL database setup

```
<br>


## 🚀 Installation

Ensure you have **Java JDK**, **Eclipse IDE**, **Apache Tomcat**, and **SQLyog** installed before running the project.

### 1. Clone the Repository

```bash
git clone https://github.com/Rdeepthiacharya/Cloud_Tailor.git
cd Cloud_Tailor
```

### 2. Import the Project into Eclipse

1. Open Eclipse.
2. Go to **File → Import**.
3. Select **General → Existing Projects into Workspace** and click **Next**.
4. Choose the cloned `Cloud_Tailor` project folder as the root directory.
5. Select the project and click **Finish**.

### 3. Set Up the Database

1. Open SQLyog and create a new MySQL database named `CloudTailor`.
2. Open the `ct.sql` file, copy the SQL queries, and run them in the newly created database to create the required tables and insert the initial data.
3. Verify that the database connection details in `Dbconnection.java` match your local MySQL configuration.

### 4. Configure Apache Tomcat

1. In Eclipse, open the **Servers** view.
2. Add a new Apache Tomcat server and select your Tomcat installation directory.
3. Add the Cloud_Tailor project to the configured server.

### 5. Configure Email Notifications

Update the Gmail SMTP credentials and settings used by `SendMail.java` to enable automated confirmation emails for regular product orders.

<br>


## 💻 Usage

### 1. Run the Application

1. Right-click the project in **Project Explorer**.
2. Select **Run As → Run on Server**.
3. Choose the configured Apache Tomcat server and click **Run**.

### 2. Access the Application

Eclipse will deploy the project and usually open it automatically in a browser. You can also access it manually using:

```text
http://localhost:8080/CloudTailor/
```

If the project uses a different context path, use the path configured in Apache Tomcat.

<br>


## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

<br>

  ## 👥 Contributors

- Deepthi G Acharya(https://github.com/rdeepthiacharya)
- Harini B K(https://github.com/Harii02)
<br><br>


<p align="center">
<strong>🧵 Threaded Heavens</strong> · Built with Java, JSP, and MySQL
</p>
