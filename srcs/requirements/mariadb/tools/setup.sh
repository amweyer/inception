#!/bin/bash

# Créer le dossier du socket s'il n'existe pas
mkdir -p /run/mysqld
chown -R mysql:mysql /run/mysqld

# Démarrer MariaDB
service mariadb start

# Attendre que MariaDB soit vraiment prêt
sleep 3




# mysql -e "SHOW DATABASES";

# su mysql -s /bin/bash -c "mariadb -e \"CREATE DATABASE IF NOT EXISTS test;\""
# su mysql -s /bin/bash -c "mariadb -e \"CREATE USER IF NOT EXISTS 'amaya'@'%' IDENTIFIED BY 'chat';\""
# su mysql -s /bin/bash -c "mariadb -e \"GRANT ALL PRIVILEGES ON test.* TO 'amaya'@'%';\""
# su mysql -s /bin/bash -c "mariadb -e \"ALTER USER 'root'@'localhost' IDENTIFIED BY 'lula';\""
# su mysql -s /bin/bash -c "mariadb -e \"FLUSH PRIVILEGES;\""



mysql -e "CREATE DATABASE IF NOT EXISTS test;"
mysql -e "CREATE USER IF NOT EXISTS 'amaya'@'%' IDENTIFIED BY 'chat';"
mysql -e "GRANT ALL PRIVILEGES ON test.* TO 'amaya'@'%';"
mysql -e "CREATE USER IF NOT EXISTS 'martin'@'%' IDENTIFIED BY 'lula';"
mysql -e "FLUSH PRIVILEGES;"

# su mysql -s /bin/bash -c "mariadb -e \"SHOW DATABASES;\""
# su mysql -s /bin/bash -c "mariadb -e \"SHOW GRANTS FOR 'amaya'@'%';\""

# mysql -e "SHOW GRANTS FOR 'amaya'@'%'";
mysql -e "SHOW DATABASES";


# mysql -e "CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;"
# mysql -e "CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';"
# mysql -e "GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%';"
# mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';"
# mysql -e "FLUSH PRIVILEGES;"
# mysql -e "SHOW DATABASES";



# mysqladmin -u root -plula shutdown
sleep 1
mysqladmin -u root shutdown

service mariadb start
mysql -e "SHOW GRANTS FOR 'martin'@'%';"
# exec mysqld_safe




# #!/bin/bash

# mkdir -p /run/mysqld
# chown -R mysql:mysql /run/mysqld
# chown -R mysql:mysql /var/lib/mysql

# service mariadb start

# sleep 3

# mysql -e "CREATE DATABASE IF NOT EXISTS \`test\`;"
# mysql -e "CREATE USER IF NOT EXISTS 'amaya'@'%' IDENTIFIED BY 'chat';"
# mysql -e "GRANT ALL PRIVILEGES ON \`test\`.* TO 'amaya'@'%';"
# mysql -e "ALTER USER 'root'@'localhost' IDENTIFIED BY 'lula';"
# mysql -e "FLUSH PRIVILEGES;"

# mysql -e " SHOW GRANTS FOR 'amaya'@'%'";

# # mysqladmin -u root -plula shutdown

# # exec mysqld_safe

# #to show priviledegs : SHOW GRANTS FOR 'wpuser'@'%';
# #TO SHOW DATABASES : SHOW DATABASES