
#!/usr/bin/env bash
set -euo pipefail

DB_NAME="school_db"
DB_USER="student"
DB_PASS="School@123"
WORKSPACE="$HOME/School-SQL"

echo "=================================="
echo "       SCHOOL SQL LAB SETUP"
echo "=================================="

# Check Ubuntu and sudo access
if ! command -v apt-get >/dev/null 2>&1; then
    echo "This script is intended for Ubuntu/Debian."
    exit 1
fi

sudo -v

echo "[1/5] Installing MySQL Server..."
sudo apt-get update
sudo apt-get install -y mysql-server

echo "[2/5] Starting MySQL..."
sudo systemctl enable --now mysql

echo "[3/5] Configuring student account and database..."

sudo mysql <<SQL
CREATE DATABASE IF NOT EXISTS \`${DB_NAME}\`;

CREATE USER IF NOT EXISTS '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'localhost'
IDENTIFIED BY '${DB_PASS}';

CREATE USER IF NOT EXISTS '${DB_USER}'@'127.0.0.1'
IDENTIFIED BY '${DB_PASS}';
ALTER USER '${DB_USER}'@'127.0.0.1'
IDENTIFIED BY '${DB_PASS}';

GRANT CREATE ON *.* TO '${DB_USER}'@'localhost';
GRANT CREATE ON *.* TO '${DB_USER}'@'127.0.0.1';

GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.*
TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON \`${DB_NAME}\`.*
TO '${DB_USER}'@'127.0.0.1';

GRANT ALL PRIVILEGES ON student\\_%.*
TO '${DB_USER}'@'localhost';
GRANT ALL PRIVILEGES ON student\\_%.*
TO '${DB_USER}'@'127.0.0.1';

FLUSH PRIVILEGES;
SQL

echo "[4/5] Installing VS Code extensions..."

if command -v code >/dev/null 2>&1; then
    code --install-extension mtxr.sqltools
    code --install-extension mtxr.sqltools-driver-mysql
else
    echo "VS Code command 'code' not found."
    echo "Install VS Code and run this script again to install extensions."
fi

echo "[5/5] Creating saved SQLTools connection..."

mkdir -p "$WORKSPACE/.vscode"

cat > "$WORKSPACE/.vscode/settings.json" <<'JSON'
{
    "sqltools.connections": [
        {
            "name": "School MySQL",
            "driver": "MySQL",
            "server": "127.0.0.1",
            "port": 3306,
            "database": "school_db",
            "username": "student",
            "password": "School@123",
            "connectionTimeout": 15
        }
    ]
}
JSON

echo
echo "=================================="
echo "       SETUP COMPLETED!"
echo "=================================="
echo "Open the School-SQL folder in VS Code."
echo "Select SQLTools > School MySQL."
echo
echo "Username: student"
echo "Password: School@123"
echo "Database: school_db"
echo
echo "Note: Student databases should start with student_"
echo "Example: student_practice"
echo "=================================="

if command -v code >/dev/null 2>&1; then
    code "$WORKSPACE"
fi

