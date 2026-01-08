# ArenaStore - Sports E-commerce Platform ⚽

ArenaStore is a full-stack e-commerce application developed as a practical project for the Web Programming course at **Newton Paiva University**. The platform is designed to provide a complete and secure shopping experience for sports apparel, featuring a modern and responsive interface.

## 🚀 Key Features

* **User Authentication:** Secure login and registration system using PHP sessions and password hashing (password_verify).
* **Dynamic Catalog:** Real-time product listing and filtering from a MySQL database.
* **Asynchronous Search:** Fast product lookup using AJAX (fetch) and JSON, including debounce logic.
* **Smart Shopping Cart:** Entirely managed via JavaScript with persistence through LocalStorage.
* **Secure Checkout:** Data integrity ensured via MySQL transactions ($conn->begin_transaction).
* **Accessibility:** Design follows WCAG 2.1 level AA contrast and legibility guidelines.

## 🛠️ Tech Stack

* **Back-end:** PHP 8.x
* **Database:** MySQL (Relational)
* **Front-end:** HTML5, CSS3 (@media queries for mobile responsiveness) and Vanilla JavaScript.
* **Security:** Implementation of Prepared Statements to prevent SQL Injection.

## 📁 Project Structure

* `/css`: Application stylesheets.
* `/img`: Product images, logos, and banners.
* `/js`: Interactive scripts (Cart, Search, Sliders).
* `/include`: Core logic files (database connection, header, and footer).
* `/sql`: Database schema (`arenastore_banco.sql`).

## ⚙️ Setup Instructions

1. Clone the repository.
2. Import the SQL script located in `/sql` into your MySQL environment.
3. Configure your database credentials in `include/conexao.php`.
4. Run the project on a local server like XAMPP or WAMP.

## 📧 Contact
Nathan Chaia | [LinkedIn](https://www.linkedin.com/in/nathan-chaia-ba57773a2)
