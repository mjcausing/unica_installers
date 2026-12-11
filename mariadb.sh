#!/usr/bin/env bash
set -euo pipefail

unset LD_LIBRARY_PATH
ODBC_SRC="/docker/unica/JdbcDrivers/mariadb-connector-odbc-3.1.24-rhel9/lib/mariadb"

echo "*** installing compat-openssl ***"
rpm -q compat-openssl11 >/dev/null || sudo rpm -ivh /docker/unica/JdbcDrivers/compat-openssl11-1.1.1k-4.el9_0.x86_64.rpm

echo "*** installing utilities ***"
sudo yum install -y libxcrypt-compat openssh-clients sshpass

echo "*** staging RHEL 9 MariaDB ODBC libraries for configureUserDB.sh ***"
sudo cp -f "${ODBC_SRC}/libmariadb.so.3" /docker/source/Maria_client_install/lib/libmariadb.so.3
sudo cp -f "${ODBC_SRC}/libmaodbc.so" /docker/source/Maria_client_install/lib/libmaodbc.so

sudo cp -f "${ODBC_SRC}/libmariadb.so.3" /usr/lib64/
sudo cp -f "${ODBC_SRC}/libmaodbc.so" /usr/lib64/
sudo ln -sf /usr/lib64/libodbc.so.2 /usr/lib64/libodbc.so
sudo ln -sf /usr/lib64/libodbcinst.so.2.0.0 /usr/lib64/libodbcinst.so
sudo ldconfig
