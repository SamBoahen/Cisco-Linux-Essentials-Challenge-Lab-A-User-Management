# Cisco NDG Linux Essentials - Lab A: User Management

## Case Scenario
As Linux Administrator, I was tasked with setting up user accounts, groups, directories, and permissions for three new departments: Engineering, Sales, and IS.

## Objectives Completed

### 1. Directory Creation
- Created directories at root: `/Engineering`, `/Sales`, `/IS`

### 2. Group Creation
- Created groups with custom GIDs:
  - `Sales` (GID 5000)
  - `Engineering` (GID 5001)
  - `IS` (GID 5002)

### 3. Administrative Users
- `Engineer_Admin` → Primary group: Engineering
- `Sales_Admin` → Primary group: Sales
- `IS_Admin` → Primary group: IS

### 4. Normal Users
- Engineering: `Engineer_1`, `Engineer_2`
- Sales: `Sales_1`, `Sales_2`
- IS: `IS_1`, `IS_2`

### 5. Permissions & Ownership
- Used `chown` to set correct user:group ownership on directories
- Used `chmod 770` to give owner and group full access, others no access
- Applied **sticky bit** (`+t`) on department directories so only file owners can delete files
- Applied **setgid** bit (`g+s`) where appropriate for inheritance

### 6. Confidential Files
- Created `confidential.txt` called it doc_*** in each department directory
- Set ownership to department admin
- Set permissions to `640` (admin can read/write, group can read only)

## Verification Commands Used

```bash
getent passwd | tail -10
getent group | tail -5
ls -ld /Engineering /Sales /IS
ls -lR /Engineering /Sales /IS
ls -l /Engineering/confidential.txt
