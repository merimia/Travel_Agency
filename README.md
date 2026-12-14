<p align="center"><img src="assets/banner.svg" alt="Travel Agency: booking website in PHP and MySQL" width="100%"></p>

# Travel Agency

A travel agency booking website built in **PHP** with a **MySQL** database, made as a school project during my BUT in computer science (2024).

<p>
<img src="https://img.shields.io/badge/PHP-777BB4?style=flat&logo=php&logoColor=white">
<img src="https://img.shields.io/badge/MySQL-4479A1?style=flat&logo=mysql&logoColor=white">
<img src="https://img.shields.io/badge/Bootstrap-7952B3?style=flat&logo=bootstrap&logoColor=white">
<img src="https://img.shields.io/badge/HTML%20%26%20CSS-E34F26?style=flat&logo=html5&logoColor=white">
</p>

## Features

**User side**
- Home page with the agency presentation and services
- Dynamic price calculator for a trip (departure, destination, options, number of travellers)
- Sign-up and login, with passwords hashed using `password_hash()`
- Online booking once logged in

**Admin side**
- Manage users, bookings, travel options, departures and destinations (create, edit, delete)

## Project structure

```
Travel_Agency/
├── index.php            Home page
├── reservation/         User side: login, sign-up, booking, data classes
│   └── Database.php     Database access (PDO)
├── Admin/               Admin dashboard
│   ├── create/          Create forms
│   └── display/         Lists, edit and delete
├── database.sql         Database schema and sample data
└── images/              Site images
```

## Run it locally

1. Install a local server such as **WAMP**, **XAMPP** or **MAMP**.
2. Copy the `Travel_Agency` folder into the server's web folder (`www` or `htdocs`).
3. Import `Travel_Agency/database.sql` into MySQL (for example with phpMyAdmin).
4. Check the connection settings in `reservation/Database.php` (database `monbd`, user `root` by default).
5. Open `http://localhost/Travel_Agency/` in your browser.

---

Made by **Ayat Merimi**
