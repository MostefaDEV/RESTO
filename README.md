# Restaurant Management System

A PHP and MySQL website for a hotel restaurant. Visitors can book rooms and the party hall, order food through a cart, send feedback and contact messages, and create an account. An admin panel lists bookings and food orders and adds or checks out rooms.

## What you need

- PHP 7.4 or newer with the `mysqli` extension
- MySQL or MariaDB

## Run it on your computer (XAMPP)

1. Copy this folder into `C:\xampp\htdocs\RESTO`.
2. Start **Apache** and **MySQL** in the XAMPP control panel.
3. Open http://localhost/phpmyadmin, create a database named `restaurentms`, open it, and import `database.sql` from the **Import** tab.
4. Open http://localhost/RESTO.

## Put it online (free PHP hosting such as InfinityFree)

1. Create a hosting account and a MySQL database in its control panel.
2. Upload every file in this folder into `htdocs` with the host's file manager or FTP.
3. Import `database.sql` with the host's phpMyAdmin.
4. On the server, edit `config.php` and set `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME` and `SITE_URL` to the values your host gives you.

Never commit your real passwords to GitHub. Keep them only in `config.php` on the server, or in environment variables if your host supports them.

## Put it online with Docker (Render)

The `Dockerfile` runs the website and its database together in one container, and loads `database.sql` every time it starts. On Render, create a **Web Service** from this repository with the **Docker** runtime. No other settings are needed.

On Render's free plan, the site sleeps after 15 minutes without visitors and takes about a minute to wake up. Every restart or new deploy also resets the database to the contents of `database.sql`, so this setup is for demos, not real customers.

## Settings (`config.php`)

| Setting | Used for |
| --- | --- |
| `DB_HOST`, `DB_USER`, `DB_PASS`, `DB_NAME` | Database connection |
| `SITE_URL` | Link inside the password reset email |
| `SMTP_USER`, `SMTP_PASS`, `SMTP_FROM_NAME` | Gmail account that sends password reset emails (use a Gmail App password) |
| `TEXTLOCAL_API_KEY`, `TEXTLOCAL_MOBILE` | Textlocal SMS account for the OTP step at checkout |

## Test logins and data in `database.sql`

- Admin login: `admin` / `admin123`. Change it in the `admin` table before going live.
- Test card at checkout: `1111222233334444`, CVV `123`. This is a demo check, not a real payment.
- Two rooms of each type (101–102, 201–202, 301–302) and one party hall.

## Known limitations

This project is fine for learning or a demo, but it isn't ready for real customers yet:

- The `admin/` pages don't check for a login, so anyone with the address can open them.
- Queries are built from form input directly, which allows SQL injection. They should use prepared statements.
- Admin passwords are stored as plain text.
- Customer input is shown on admin pages without escaping (XSS).
- The hall availability check doesn't look at the chosen date.
