# school-sql-setup
helps my bakaaa class to setup the sql.


# School SQL Lab

Welcome to the School SQL Lab!

This project sets up MySQL Server and VS Code SQLTools on Ubuntu computers.

## Installation

Open Terminal and run:

```bash
git clone https://github.com/prashant2007n-collab/school-sql-setup.git
cd school-sql-setup
chmod +x setup.sh
./setup.sh
```

The setup script will ask for administrator permission.

## Connecting to MySQL

1. Open the `School-SQL` folder in VS Code.
2. Open the SQLTools panel.
3. Select `School MySQL`.
4. Click Connect.

The connection is already configured.

## MySQL Login

- Username: `student`
- Password: `School@123`
- Host: `127.0.0.1`
- Port: `3306`
- Default database: `school_db`

Do not use the MySQL root account.

## Your First SQL Queries

### 1. Check available databases

```sql
SHOW DATABASES;
```

### 2. Create your own database

Always start your database name with `student_`.

```sql
CREATE DATABASE student_practice;
```

### 3. Select your database

```sql
USE student_practice;
```

### 4. Create a table

```sql
CREATE TABLE students (
    id INT,
    name VARCHAR(50),
    age INT
);
```

### 5. Insert data

```sql
INSERT INTO students
VALUES (1, 'Rahul', 17);
```

### 6. View your data

```sql
SELECT * FROM students;
```

## Common Errors

### Access denied for user 'root'@'localhost'

Do not connect using root.

Use the saved `School MySQL` connection and the student account.

### Access denied when creating a database

Make sure the database name starts with `student_`.

Example:

```sql
CREATE DATABASE student_practice;
```

### Can't connect to MySQL server

Open Terminal and check:

```bash
sudo systemctl status mysql
```

If it is stopped, run:

```bash
sudo systemctl start mysql
```

### Table already exists

Choose another table name or inspect existing tables:

```sql
SHOW TABLES;
```

## Important

- Do not store personal or sensitive information.
- All students using the shared student account can access the same permitted databases.
- Do not modify or delete databases belonging to other students.
- Your practice database is stored on the computer you are using.
