A full-stack operational management system designed for a real recycling business focused on peritoneal dialysis materials.

This project aims to digitalize and optimize the daily workflow of material collection, payments, sales, and basic accounting, while serving as a personal portfolio project to demonstrate backend architecture, database design, and full-stack development skills.

---

## 🚀 Project Overview

The system manages the complete lifecycle of recyclable material:

1. Collection from patients
2. Payment based on collected weight
3. Transportation tracking (kilometers per collection)
4. Storage (simple model)
5. Sale by weight
6. Operational expenses
7. Profit calculation

The application supports both **local and remote access** via a web interface.

---

## ✨ Core Features

### 👥 User Management
- Role-based access control (Admin / Collector)
- Secure authentication
- Only Admin users can register new users and collectors

---

### 🧍 Patients
- Register and manage patients
- Track collection history per patient
- Enable / disable patients

---

### 🚚 Collections (Core Module)
Each collection records:

- Patient
- Collector
- Vehicle
- Date
- Weight (kg)
- Price per kg
- Total paid
- Kilometers traveled
- Payment method
- Notes

Fuel cost is calculated automatically using kilometers traveled and a configurable cost per km.

---

### 🚗 Vehicles
- Vehicle registration
- Assignment to collectors
- Mileage tracking

---

### 💰 Sales
- Record sales by total weight
- Price per kg
- Total received
- Buyer information

---

### 📉 Expenses
- Operational expenses:
  - Rent
  - Food
  - Other costs
- Date-based tracking

---

### 📊 Financial Reports

The system can calculate:

- Total income from sales
- Total paid to patients
- Fuel costs
- Operational expenses
- Net profit

All calculations are handled directly at database/query level.

---

## 🏗 Tech Stack

### Backend
- NestJS
- TypeScript
- PostgreSQL
- JWT Authentication
- Prisma ORM (planned)

### Frontend
- React
- TypeScript
- Vite
- TailwindCSS

### Infrastructure
- Docker
- Docker Compose
- Nginx (production)
- VPS deployment (planned)

---

## 🗄 Database

PostgreSQL relational model including:

- Users & Roles
- Patients
- Collectors
- Vehicles
- Collections
- Sales
- Expenses
- System Configuration

The design focuses on:

- Referential integrity
- Historical consistency
- Financial traceability
- Scalability

---

## 🎯 Project Goals

- Apply software engineering principles to a real business problem
- Practice database modeling and normalization
- Build clean backend architecture with NestJS
- Implement role-based authorization
- Learn TypeScript in production context
- Deploy a complete full-stack system

---

## 📈 Future Improvements

- Inventory module
- Advanced reporting dashboards
- PDF / Excel export
- Charts and analytics
- Audit logs
- Mobile-friendly UI
- Multi-vehicle routing
- Monthly automated reports

---

## 🧠 Author

**Julian Esteban Meneses**

Systems Engineering student  
Personal recycling business owner  

This project is part of my professional portfolio and continuous learning process.

---

## ⚠️ Disclaimer

This system is designed for educational and personal business use.  
It is not intended to replace professional accounting software.

---

## 📄 License

MIT




