# ArenaStore - Sports E-commerce Platform ⚽

[cite_start]ArenaStore is a full-stack e-commerce application developed as a practical project for the Web Programming course at **Newton Paiva University**. [cite: 2, 3] [cite_start]The platform is designed to provide a complete and secure shopping experience for sports apparel, featuring a modern and responsive interface. [cite: 4, 7]

## 🚀 Key Features

* [cite_start]**User Authentication:** Secure login and registration system using PHP sessions and password hashing (password_verify). [cite: 57, 58]
* [cite_start]**Dynamic Catalog:** Real-time product listing and filtering from a MySQL database. [cite: 58]
* [cite_start]**Asynchronous Search:** Fast product lookup using AJAX (fetch) and JSON, including debounce logic. [cite: 58, 62]
* [cite_start]**Smart Shopping Cart:** Entirely managed via JavaScript with persistence through LocalStorage. [cite: 58, 69]
* [cite_start]**Secure Checkout:** Data integrity ensured via MySQL transactions ($conn->begin_transaction). [cite: 61]
* [cite_start]**Accessibility:** Design follows WCAG 2.1 level AA contrast and legibility guidelines. [cite: 11]

## 🛠️ Tech Stack

* [cite_start]**Back-end:** PHP 8.x [cite: 57]
* [cite_start]**Database:** MySQL (Relational) [cite: 57, 60]
* [cite_start]**Front-end:** HTML5, CSS3 (@media queries for mobile responsiveness) and Vanilla JavaScript. [cite: 30, 57]
* [cite_start]**Security:** Implementation of Prepared Statements to prevent SQL Injection. [cite: 58, 67]

## 📁 Project Structure

* [cite_start]`/css`: Application stylesheets. [cite: 45]
* [cite_start]`/img`: Product images, logos, and banners. [cite: 51]
* [cite_start]`/js`: Interactive scripts (Cart, Search, Sliders). [cite: 48, 58]
* [cite_start]`/include`: Core logic files (database connection, header, and footer). [cite: 60]
* `/sql`: Database schema (`arenastore_banco.sql`).

## ⚙️ Setup Instructions

1.  Clone the repository.
2.  Import the SQL script located in `/sql` into your MySQL environment.
3.  [cite_start]Configure your database credentials in `include/conexao.php`. [cite: 60]
4.  Run the project on a local server like XAMPP or WAMP.

## 📧 Contact
Nathan Chaia | [LinkedIn](https://www.linkedin.com/in/nathan-chaia-ba57773a2)