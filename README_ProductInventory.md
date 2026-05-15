# 📦 Product Inventory Management System — Salesforce

A **menu-driven Product Inventory Management System** built on the Salesforce platform using the **Model-View-Controller (MVC)** architecture. This project covers full CRUD operations via an Apex backend, a Visualforce frontend, and a simulated menu-driven console using Execute Anonymous.

---

## 📋 Table of Contents
- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Step 1 — Create the Custom Object](#step-1--create-the-custom-object)
- [Step 2 — Create the Apex Class (CRUD Logic)](#step-2--create-the-apex-class-crud-logic)
- [Step 3 — Implementing the Menu](#step-3--implementing-the-menu)
- [Step 4 — Testing & Logs](#step-4--testing--logs)
- [Step 5 — Apex Controller for Visualforce](#step-5--apex-controller-for-visualforce)
- [Step 6 — The Visualforce Page](#step-6--the-visualforce-page)

---

## Overview

This project simulates a menu-driven Product Inventory System inside Salesforce. Using a numbered `choice` variable in the Execute Anonymous window, users can run ADD, VIEW, UPDATE, and DELETE operations — mimicking the behavior of a traditional console menu.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | Salesforce (Developer Org) |
| Backend | Apex Classes |
| Frontend | Visualforce Page |
| Database | Salesforce Custom Object (`Product_Inventory__c`) |
| Testing | Execute Anonymous (Developer Console) |

---

## Architecture

```
┌────────────────────────────────────────────┐
│             Visualforce Page               │  ← View (UI)
│      (ProductInventoryManagement.page)     │
└───────────────────┬────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────┐
│           Apex Controller                  │  ← Controller (Logic)
│ (ProductInventoryManager / Controller)     │
└───────────────────┬────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────┐
│         Salesforce Custom Object           │  ← Model (Data)
│          (Product_Inventory__c)            │
└────────────────────────────────────────────┘
```

---

## Step 1 — Create the Custom Object

### 1.1 Create the Custom Object
1. Go to **Setup** → **Object Manager** → **Create** → **Custom Object**
2. **Label:** `Product Inventory`
3. **Plural Label:** `Product Inventories`
4. **Record Name:** `Product ID` → Data Type: `Auto Number` → Format: `PROD-{0000}`
5. Click **Save**

### 1.2 Add Custom Fields
Navigate to **Fields & Relationships** on `Product_Inventory__c` and create:

| Field Label | API Name | Data Type |
|---|---|---|
| Product Name | `Product_Name__c` | Text(100) |
| Serial No | `Serial_No__c` | Text(50) |
| Manufacture Date | `Manufacture_Date__c` | Date |
| Expiry Date | `Expiry_Date__c` | Date |

---

## Step 2 — Create the Apex Class (CRUD Logic)

1. Open the **Developer Console** (Gear icon → Developer Console)
2. Go to **File** → **New** → **Apex Class**
3. Name it: `ProductInventoryManager`
4. Paste the code from `ProductInventoryManager.cls`
5. Click **Save** (`Cmd + S`)

---

## Step 3 — Implementing the Menu

1. Open the **Developer Console**
2. Press `Cmd + E` to open **Execute Anonymous** window
3. Paste the code from `ProductInventoryMenu_ExecuteAnonymous.cls`
4. **Change the `choice` number** to test different operations:

| Choice | Operation | Description |
|---|---|---|
| `1` | Add Product | Inserts a new `Product_Inventory__c` record |
| `2` | View All | Queries and prints all product records |
| `3` | Update Expiry Date | Updates expiry date for a given Product ID |
| `4` | Delete Product | Deletes the record matching the given Product ID |

---

## Step 4 — Testing & Logs

1. Click **Execute** in the Execute Anonymous window
2. Check **Open Log** before executing
3. In the log viewer, check **Debug Only** to filter output
4. You will see output like:
```
USER_DEBUG | Product added successfully! ID: PROD-0001
USER_DEBUG | --- Product Inventory List ---
USER_DEBUG | ID: PROD-0001 | Product: Paracetamol 500mg | Serial: SN-20250001 | Expiry: 2027-01-10
```

---

## Step 5 — Apex Controller for Visualforce

1. In the **Developer Console**, go to **File** → **New** → **Apex Class**
2. Name it: `ProductInventoryController`
3. Paste the code from `ProductInventoryController.cls`
4. Click **Save**

---

## Step 6 — The Visualforce Page

1. Go to **Setup** → search **Visualforce Pages** → click **New**
2. **Name:** `ProductInventoryManagement`
3. Paste the markup from `ProductInventoryManagement.page`
4. Click **Save**

### Access the Page
```
https://<your-org-domain>.salesforce.com/apex/ProductInventoryManagement
```

---

## Project Structure

```
salesforce-product-inventory/
│
├── ProductInventoryManager.cls                  # Static CRUD methods (Execute Anonymous)
├── ProductInventoryMenu_ExecuteAnonymous.cls    # Menu script to run in Execute Anonymous
├── ProductInventoryController.cls               # Controller for Visualforce page
├── ProductInventoryManagement.page              # Visualforce UI — form + records table
└── README.md
```

---

> Built for educational purposes on the Salesforce Platform using Apex MVC.
