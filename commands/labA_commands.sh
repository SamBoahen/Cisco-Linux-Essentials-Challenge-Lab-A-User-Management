#!/usr/bin/env bash
# =============================================
# Cisco NDG Linux Essentials - Lab A
# User and Group Management
# =============================================

echo "=== Starting Lab A - User Management ==="

# 1. Create department directories at root
sudo mkdir -p /Engineering /Sales /IS

# 2. Create groups for each department
sudo groupadd -g 5000 Sales
sudo groupadd -g 5001 Engineering
sudo groupadd -g 5002 IS

# 3. Create Administrative users (primary group = department group)
sudo useradd -m -s /bin/bash -c "Engineering Admin" -g Engineering Engineer_Admin
sudo useradd -m -s /bin/bash -c "Sales Admin" -g Sales Sales_Admin
sudo useradd -m -s /bin/bash -c "IS Admin" -g IS IS_Admin

# 4. Create 2 normal users per department
sudo useradd -m -s /bin/bash -g Engineering Engineer_1
sudo useradd -m -s /bin/bash -g Engineering Engineer_2
sudo useradd -m -s /bin/bash -g Sales Sales_1
sudo useradd -m -s /bin/bash -g Sales Sales_2
sudo useradd -m -s /bin/bash -g IS IS_1
sudo useradd -m -s /bin/bash -g IS IS_2

# 5. Set directory ownership and permissions
sudo chown Engineer_Admin:Engineering /Engineering
sudo chown Sales_Admin:Sales /Sales
sudo chown IS_Admin:IS /IS

sudo chmod 770 /Engineering /Sales /IS
sudo chmod +t /Engineering /Sales /IS          # Sticky bit - only owner can delete files

# 6. Create confidential document in each department
echo "This file contains confidential information for the department." | sudo tee /Engineering/confidential.txt > /dev/null
echo "This file contains confidential information for the department." | sudo tee /Sales/confidential.txt > /dev/null
echo "This file contains confidential information for the department." | sudo tee /IS/confidential.txt > /dev/null

sudo chown Engineer_Admin:Engineering /Engineering/confidential.txt
sudo chown Sales_Admin:Sales /Sales/confidential.txt
sudo chown IS_Admin:IS /IS/confidential.txt

sudo chmod 640 /Engineering/confidential.txt
sudo chmod 640 /Sales/confidential.txt
sudo chmod 640 /IS/confidential.txt

echo "=== Lab A Setup Completed ==="
