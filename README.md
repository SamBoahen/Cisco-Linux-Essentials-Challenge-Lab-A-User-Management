# Cisco Linux Essentials - Lab A: User Management

## Overview
This repository contains my work for **Lab A - User Management** from the Cisco Networking Academy Linux Essentials course.

In this lab, I practiced creating users, groups, directories, and setting proper permissions on a RHEL 9 system.

## Lab Objectives Completed

### 1. Directory Creation
- Created department directories at the root (`/`):
  - `/Engineering`
  - `/Sales`
  - `/IS`

### 2. Group Creation
- Created three groups:
  - `Sales` (GID 5000)
  - `Engineering` (GID 5001)
  - `IS` (GID 5002)

### 3. User Creation
- **Administrative users** (one per department with primary group):
  - `Engineer_Admin`
  - `Sales_Admin`
  - `IS_Admin`
- **Normal users** (two per department):
  - Engineering: `Engineer_1`, `Engineer_2`
  - Sales: `Sales_1`, `Sales_2`
  - IS: `IS_1`, `IS_2`

### 4. Permissions and Ownership
- Set correct user and group ownership on each department directory
- Applied `770` permissions (owner + group full access, others no access)
- Applied **sticky bit** (`+t`) so only file owners can delete files
- Applied **setgid** bit (`g+s`) for proper group inheritance

### 5. Confidential Files
- Created `confidential.txt` in each department
- Set ownership to the department administrator
- Set permissions to `640` (admin can read/write, department members can read only)

## Technologies Used
- RHEL 9
- User and group management (`useradd`, `groupadd`, `usermod`)
- Permission management (`chown`, `chmod`)
- Sticky bit and setgid bit

## Key Learnings
- Difference between Primary and Supplementary groups
- How to use `chown`, and `chmod` together
- Importance of the sticky bit for shared directories
- Proper use of `sudo` and recursive flags (`-R`)
- Understanding file permissions in a multi-user environment

## Repository Contents
- `commands.sh` — All commands used in the lab
- `notes.md` — Detailed notes and explanations
- Department folders (`Engineering/`, `Sales/`, `IS/`) — Final lab setup

## How to Run
This is a documentation repository for the lab. No execution is required, but all commands are saved in `commands.sh` for reference.

---

Made as part of the **Cisco Networking Academy - Linux Essentials** course.

Date: April 05 2026
