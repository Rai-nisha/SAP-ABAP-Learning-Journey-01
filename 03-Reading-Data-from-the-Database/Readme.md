# 📘 Reading Data from the Database

## 📚 Table of Contents

1. [Investigating a Table Definition](#-investigating-a-table-definition)
    - [Database Table](#-1-what-is-a-database-table)
    - [Relational Database](#-2-what-is-a-relational-database)
    - [Database Table Key](#-3-what-is-a-database-table-key)
    - [Database-Independent Table Definition](#-4-database-independent-table-definition)
    - [Database Table Editor in ADT (Eclipse)](#-5-database-table-editor-in-adt-(eclipse))
    - [Client-Specific Data](#-6-what-is-client-specific-data)
    - [What is MANDT](#-7-what-is-mandt)
    - [Cross-Client](#-8-what-is-cross-client)
    - [How Does ABAP SQL Handle Clients](#-9-how-does-abap-sql-handle-clients)
    - [Client-Dependent vs Client-Independent Tables]( #-10-client-dependent-vs-client-independent-tables)
3. [Implementing Basic SELECT statement](#-implementing-basic-select-statement)
4. [Working with CDS Views](#-working-with-cds-views)


---

## 📘 Investigating a Table Definition

### 🔹 1. What is a Database Table?

A database table is used to store data in rows and columns.

- **Row:** Represents one complete record.
- **Column:** Represents a particular field or information.
- **Table:** Collection of related records.

### Example

| Airline Code | Airline Name | Country |
|---|---|---|
| AA | American Airlines | USA |
| JL | Japan Airlines | Japan |
| LH | Lufthansa | Germany |

🔍 In SAP ABAP, database tables store business data such as employee details, customer information, sales orders, and flight details.

---

### 🔹 2. What is a Relational Database?

A relational database stores information in multiple tables that are connected through common fields.

### Example

**Airline Table**

| Airline Code | Airline Name |
|---|---|
| AA | American Airlines |
| LH | Lufthansa |

**Flight Table**

| Flight Number | Airline Code |
|---|---|
| 100 | AA |
| 200 | LH |

🔍 The `Airline Code` connects both tables.

For example, flight number `100` belongs to American Airlines because its airline code is `AA`.

---

### 🔹 3. What is a Database Table Key?

A key is a field or combination of fields that uniquely identifies a record in a database table.

### Example

| Employee ID | Employee Name |
|---|---|
| 101 | Rahul |
| 102 | Priya |
| 103 | Amit |

Here, `Employee ID` is the key because every employee has a unique ID.

### Types of Keys

- **Single Key:** A single field uniquely identifies a record.
- **Composite Key:** Two or more fields together uniquely identify a record.

💻 Example of a Composite Key:

`Airline Code + Connection Number`

🔍 Both fields together uniquely identify a connection.

---

### 🔹 4. Database-Independent Table Definition

Earlier, SAP supported different database management systems, such as:

- Oracle
- Microsoft SQL Server
- IBM DB2
- SAP HANA

Each database system had its own way of defining database objects.

SAP introduced the ABAP Dictionary to define database tables independently of the underlying database system.

#### How to Create a Table in SAP?

Use transaction code `SE11` (ABAP Dictionary).

A developer can define:

- Table Name
- Fields
- Data Elements
- Domains
- Data Types
- Key Fields

🔍 SAP handles the database-specific implementation based on the table definition.

⚠️ Newer SAP ABAP environments, including SAP BTP ABAP Environment, run on SAP HANA.

---

### 🔹 5. Database Table Editor in ADT (Eclipse)

ADT (ABAP Development Tools) provides a dedicated editor in Eclipse for creating, viewing, and modifying database table definitions.

Instead of using only SAP GUI transaction `SE11`, developers can work with database tables directly in Eclipse.

#### What Can We Define Using the ADT Table Editor?

- Table Name
- Field Names
- Data Types
- Data Elements
- Key Fields
- Technical Properties

#### How to Create a Database Table in ADT?

1. Open Eclipse.
2. Open your ABAP Project.
3. Navigate to your package.
4. Right-click the package.
5. Select **New → Other ABAP Repository Object**.
6. Search for **Database Table**.
7. Enter the table name and create the object.
8. Define the required fields and properties.

#### ADT vs SAP GUI (SE11)

| ADT (Eclipse) | SAP GUI (SE11) |
|---|---|
| Provides a table editor in Eclipse. | Provides a table editor in SAP GUI. |
| Part of ABAP Development Tools. | Part of ABAP Dictionary. |
| Used to create and maintain table definitions. | Used to create and maintain table definitions. |

🔍 Both tools allow ABAP developers to work with database table definitions.

🔑 **Key Point:** ADT provides a dedicated editor for database table definitions, making it possible to develop and maintain tables directly in Eclipse.

---

### 🔹 6. What is Client-Specific Data?

An SAP system can contain multiple clients.

A client is a separate logical environment within an SAP system.

### Example

| Client | Business |
|---|---|
| 100 | Company A |
| 200 | Company B |
| 300 | Company C |

Each client can maintain its own business data.

### Example: Employee Table

| MANDT | Employee ID | Employee Name |
|---|---|---|
| 100 | 101 | Rahul |
| 100 | 102 | Priya |
| 200 | 101 | Amit |
| 200 | 102 | Neha |

🔍 Employee ID `101` can exist in both clients because the complete key consists of:

`MANDT + Employee ID`

---

### 🔹 7. What is MANDT?

`MANDT` is the standard SAP field used to identify a client.

It stores the client number.

Examples:

- `100` → Client 100
- `200` → Client 200
- `300` → Client 300

🔍 In a client-dependent table, `MANDT` is generally the first key field.

---

### 🔹 8. What is Cross-Client?

In SAP, the table definition is cross-client, but the data stored in the table can be client-specific.

### Example

Suppose we create a custom table named `ZEMPLOYEE`.

- The table structure is available across clients.
- The employee data can be different for each client.

| Concept | Meaning |
|---|---|
| Table Definition | Structure of the table |
| Cross-Client | Definition is shared across clients |
| Client-Specific Data | Data is separated by client |
| MANDT | Identifies the client |

---

### 🔹 9. How Does ABAP SQL Handle Clients?

ABAP SQL automatically handles client filtering when accessing client-dependent tables using normal client-dependent access.

### 💻 Example

```abap
SELECT *
  FROM zemployee
  INTO TABLE @DATA(lt_employee).
```

If the user is logged into client `100`, ABAP SQL automatically retrieves records belonging to client `100`.

You do not need to explicitly write:

```abap
WHERE mandt = '100'
```

🔍 ABAP SQL automatically applies the current client restriction for normal access to client-dependent tables.

⚠️ Special client-handling additions, such as `USING CLIENT`, can change this behavior.

---

### 🔹 10. Client-Dependent vs Client-Independent Tables

| Client-Dependent Table | Client-Independent Table |
|---|---|
| Contains a client field (`MANDT`). | Does not contain a client field. |
| Data is separated by client. | Data is shared across clients. |
| `MANDT` is generally the first key field. | No client key is required. |
| ABAP SQL automatically filters by current client during normal access. | No automatic client filtering is required. |

---

## 🔑 Key Takeaways

- A database table stores information in rows and columns.
- A relational database connects related tables.
- A key uniquely identifies a database record.
- SAP uses the ABAP Dictionary (`SE11`) to define database tables.
- `MANDT` identifies the client in client-dependent tables.
- Table definitions are cross-client, while business data can be client-specific.
- ABAP SQL automatically handles client filtering for normal access to client-dependent tables.
- SAP BTP ABAP Environment runs on SAP HANA.

---

## 🔹 Interview Questions

**1. What is a database table?**

A database table is a structure used to store data in rows and columns.

**2. What is a primary key?**

A primary key is a field or combination of fields that uniquely identifies each record.

**3. What is MANDT in SAP ABAP?**

MANDT is the standard client field used to identify the SAP client.

**4. What is a client-dependent table?**

A client-dependent table contains a client field, usually MANDT, to separate data between clients.

**5. What is a client-independent table?**

A client-independent table does not contain a client field, and its data is shared across clients.

**6. What is the difference between cross-client and client-specific?**

Cross-client means the table definition is available across clients, whereas client-specific means the data is maintained separately for each client.

**7. Which transaction code is used to investigate table definitions?**

`SE11` – ABAP Dictionary.

---

📚 **Learning Topic:** SAP ABAP – Database Table Definitions  
🎯 **Objective:** Understand database tables, keys, relationships, clients, and client handling in ABAP SQL.
