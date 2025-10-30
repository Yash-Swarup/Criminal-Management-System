# ⚖️ Criminal Management System

## 👥 Team Members
- **Yash Swarup (PES2UG22CS676)**
- **Trisha Gupta (PES2UG22CS630)**

---

## 🧭 Overview

The **Criminal Management System (CMS)** is a database-driven web application designed to digitalize and manage information related to criminal cases, suspects, victims, witnesses, court hearings, and law enforcement operations.

The system enables two main user roles — **Admin** and **Operator** — to perform CRUD (Create, Read, Update, Delete) operations on various entities securely and efficiently through an interactive Python-based UI.

---

## 🎯 Objectives

- Centralize all criminal, case, and court-related data.  
- Provide seamless CRUD operations for different user roles.  
- Maintain data integrity with **MySQL triggers, procedures, and constraints**.  
- Offer an intuitive, role-based user interface for database management.  

---

## 🏗️ System Architecture

```
+-------------------+
|     Frontend      | ← Python (Streamlit / Flask)
+-------------------+
          ↓
+-------------------+
|   Backend Logic   | ← CRUD operations (Python scripts)
|  (db_operations)  |
+-------------------+
          ↓
+-------------------+
|   MySQL Database  | ← Criminal, Case, Lawyer, Victim, etc.
+-------------------+
```

---

## ⚙️ Technologies Used

| Component | Technology |
|------------|-------------|
| **Frontend** | Streamlit / Flask |
| **Backend** | Python |
| **Database** | MySQL |
| **ORM / DB Access** | `mysql.connector` |
| **Languages** | Python, SQL |
| **IDE** | VS Code / PyCharm |

---

## 🗂️ Database Structure

### Main Tables:
1. **criminal** – Stores personal details of criminals.  
2. **crime** – Contains crime descriptions and types.  
3. **victim** – Records information about victims.  
4. **witness** – Manages witness details for cases.  
5. **lawyer** – Maintains assigned lawyers for cases.  
6. **case_details** – Core table linking all case entities.  
7. **criminal_family** – Tracks family members and relations.  
8. **court_hearing** – Logs hearing dates and outcomes.

Additional relationships:
- `case ↔ evidence`
- `case ↔ suspect`

---

## 🔄 Functionalities

### 👮 Operator Role
- View and manage case details.  
- Add, update, or delete criminal records.  
- Record hearing updates.  
- Search for cases or individuals.

### ⚖️ Admin Role
- Full access to CRUD operations on all tables.  
- Manage users, assign roles.  
- Maintain database integrity and backups.  
- Review and monitor all operations.

---

## 🧩 Core Python Files

| File | Description |
|------|--------------|
| `app.py` | Main entry point to run the web application |
| `db_connection.py` | Establishes connection to MySQL |
| `db_operations.py` | Contains SQL queries and utility functions |
| `create.py`, `read.py`, `update.py`, `delete.py` | CRUD operation modules |
| `login.py`, `signup.py` | Handles authentication and access |
| `Criminal_management_system.sql` | Database schema and sample data |

---

## ⚙️ Installation & Setup

### Prerequisites
- Python 3.10+
- MySQL Server 8+
- `pip` for Python dependencies

### Steps
1. **Clone the Repository**
   ```bash
   git clone https://github.com/<your-username>/Criminal-Management-System.git
   cd Criminal-Management-System
   ```

2. **Set Up the Database**
   ```bash
   mysql -u root -p < Criminal_management_system.sql
   ```

3. **Install Dependencies**
   ```bash
   pip install mysql-connector-python streamlit
   ```

4. **Run the Application**
   ```bash
   streamlit run app.py
   ```
   or if using Flask:
   ```bash
   python app.py
   ```

---

## 🧠 Features

✅ Role-based authentication (Admin & Operator)  
✅ Full CRUD operations for all entities  
✅ Interactive Python UI  
✅ MySQL triggers and stored procedures  
✅ Secure login and registration  
✅ Real-time database updates  
✅ Error handling and user-friendly messages  

---

## 🧪 Example Use Case

1. **Admin** logs in and adds a new criminal record.  
2. Links the record to an existing case using `case_details`.  
3. **Operator** updates court hearing details post-verdict.  
4. System auto-updates relationships using SQL triggers.

---

## 📄 Documentation

The project includes complete documentation:
- **SRS Document** – Functional and non-functional requirements.  
- **Design Document** – ER diagrams, class diagrams, and data flow.  
- **PPD Document** – Project plan and timeline.  
- **Final Report (CMS_FINAL_REPORT.pdf)** – Complete project explanation.  

---

## 🚀 Future Enhancements

- Integrate **facial recognition** for criminal verification.  
- Enable **real-time case tracking dashboards**.  
- Add **email/SMS notifications** for court updates.  
- Deploy system on **AWS / Azure cloud infrastructure**.  

---

## 🧾 License

This project is developed as part of an academic submission at **PES University**.  
All rights reserved © 2025 – *Team Criminal Management System*.
