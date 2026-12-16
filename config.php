<?php
// Site settings. Each value is read from an environment variable if one is set,
// otherwise the default after ?: is used.
// On a host without environment variables (InfinityFree, cPanel...), edit the
// defaults on the server only. Never commit real passwords to GitHub.

// Database (one database holds every table, see database.sql)
define('DB_HOST', getenv('DB_HOST') ?: 'localhost');
define('DB_USER', getenv('DB_USER') ?: 'root');
define('DB_PASS', getenv('DB_PASS') ?: '');
define('DB_NAME', getenv('DB_NAME') ?: 'restaurentms');

// Address of the site, used in password reset emails (no slash at the end)
define('SITE_URL', getenv('SITE_URL') ?: 'http://localhost/RESTO');

// Gmail account that sends password reset emails (use a Gmail "App password")
define('SMTP_USER', getenv('SMTP_USER') ?: 'your-email@gmail.com');
define('SMTP_PASS', getenv('SMTP_PASS') ?: 'your-app-password');
define('SMTP_FROM_NAME', getenv('SMTP_FROM_NAME') ?: 'Restaurant');

// Textlocal SMS API (OTP verification)
define('TEXTLOCAL_API_KEY', getenv('TEXTLOCAL_API_KEY') ?: 'your-textlocal-api-key');
define('TEXTLOCAL_MOBILE', getenv('TEXTLOCAL_MOBILE') ?: 'your-mobile-number');
