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
## 📘 Implementing Basic SELECT statement.

ABAP SQL is used to retrieve, insert, update, and delete data from database tables in SAP.

The `SELECT` statement is used to read data from a database table.

In this topic, we will learn:
- Basic ABAP SQL syntax.
- How to read a single field from a database table.
- How to read multiple fields from a single record.
- How to use the WHERE condition.
- How to handle empty results using SY-SUBRC.

---

### 🔹 What is SQL?

SQL stands for **Structured Query Language**.

It is used to communicate with relational databases and perform operations on database tables.

SQL has three main components:

| Component | Full Form | Purpose |
|---|---|---|
| DML | Data Manipulation Language | Works with table data. |
| DDL | Data Definition Language | Creates and deletes database objects. |
| DCL | Data Control Language | Controls access to data. |

#### 🔍 Common SQL Statements

| Statement | Purpose |
|---|---|
| SELECT | Reads data from a table. |
| INSERT | Adds new records. |
| UPDATE | Changes existing records. |
| DELETE | Deletes records. |

**Note:** In ABAP, these database operations are performed using ABAP SQL.

---

### 🔹 What is ABAP SQL?

ABAP SQL is an SQL interface integrated into the ABAP programming language.

Earlier, it was called **Open SQL**.

It allows developers to write database-independent SQL statements in ABAP.

#### 🔍 How ABAP SQL Works

When we write an ABAP SQL statement:

1. The ABAP program sends the SQL statement to the database interface.
2. The database interface translates ABAP SQL into Native SQL.
3. The database executes the query.
4. The result is returned to the ABAP program.

**Key Point:** The database interface also handles ABAP-specific tasks, such as automatic client handling.

---

### 🔹 Basic SELECT Statement Syntax

The `SELECT` statement is used to retrieve data from database tables.

#### 💻 Syntax

```abap
SELECT
  FROM database_table
  FIELDS field1, field2
  WHERE condition
  INTO @variable.
```

#### 🔍 Important Clauses

| Clause | Description |
|---|---|
| SELECT | Starts the data retrieval statement. |
| FROM | Specifies the database table or view. |
| FIELDS | Specifies the columns to retrieve. |
| WHERE | Specifies conditions to filter records. |
| INTO | Specifies where the retrieved data is stored. |

#### 🔹 Understanding Each Clause

**1. FROM – Data Source**

Specifies the database table from which data is retrieved.

```abap
FROM /dmo/connection
```

**2. FIELDS – Required Columns**

Specifies which columns we want to retrieve.

```abap
FIELDS airport_from_id, airport_to_id
```

**3. WHERE – Filter Condition**

Specifies which records should be selected.

```abap
WHERE carrier_id = 'LH'
```

Multiple conditions can be combined using AND and OR.

```abap
WHERE carrier_id = 'LH'
  AND connection_id = '0400'
```

**4. INTO – Target Variable**

Stores the retrieved data in an ABAP variable.

```abap
INTO @airport_from_id.
```

**Note:** The `@` symbol identifies an ABAP variable inside an ABAP SQL statement.

---

### 🔹 SELECT SINGLE – Reading a Single Record

`SELECT SINGLE` is used to retrieve one database record.

#### 💻 Example 1: Read a Single Field

```abap
DATA airport_from_id TYPE /dmo/airport_from_id.

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id
  WHERE carrier_id    = 'LH'
    AND connection_id = '0400'
  INTO @airport_from_id.
```

#### 🔍 Explanation

- `SELECT SINGLE` reads one record.
- `FROM /dmo/connection` specifies the database table.
- `FIELDS airport_from_id` retrieves the departure airport ID.
- `WHERE` searches for the specified airline and connection.
- `INTO @airport_from_id` stores the result in the variable.

**Result:** The departure airport ID of flight connection LH 0400 is stored in `airport_from_id`.

---

### 🔹 Reading Multiple Fields from a Single Record

Sometimes we need multiple columns from the same database record.

We can specify multiple fields in the FIELDS clause.

#### 💻 Example 2: Read Multiple Fields

```abap
DATA airport_from_id TYPE /dmo/airport_from_id.
DATA airport_to_id   TYPE /dmo/airport_to_id.

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id, airport_to_id
  WHERE carrier_id    = 'LH'
    AND connection_id = '0400'
  INTO ( @airport_from_id, @airport_to_id ).
```

#### 🔍 Explanation

- `airport_from_id` stores the departure airport.
- `airport_to_id` stores the destination airport.
- Both values are retrieved from the same database record.

**Important:** The order of variables in INTO must match the order of fields in FIELDS.

---

### 🔹 Understanding SY-SUBRC

`SY-SUBRC` is a system field in ABAP.

It indicates whether an ABAP statement was executed successfully.

#### 🔍 SY-SUBRC Values After SELECT

| Value | Meaning |
|---|---|
| 0 | Record found successfully. |
| 4 | No record found. |

#### 💻 Example 3: Handling an Empty Result

```abap
DATA airport_from_id TYPE /dmo/airport_from_id.

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id
  WHERE carrier_id    = 'XX'
    AND connection_id = '1234'
  INTO @airport_from_id.

IF sy-subrc = 0.

  out->write( |Flight found: { airport_from_id }| ).

ELSE.

  out->write( 'No flight record found!' ).

ENDIF.
```

#### 🔍 Explanation

- First, SELECT SINGLE searches for the requested record.
- If the record exists, SY-SUBRC becomes 0.
- If the record does not exist, SY-SUBRC becomes 4.
- IF checks whether the record was found.
- ELSE executes when no record is found.

#### ⚠️ Important Point

If SELECT does not find a record, the target variable is not automatically initialized or cleared.

It may still contain an old value.

Therefore, always check SY-SUBRC immediately after SELECT when handling missing records.

---

### 🔹 Importance of WHERE Clause

The WHERE clause filters records based on specified conditions.

#### 💻 Example

```abap
SELECT
  FROM /dmo/connection
  FIELDS carrier_id, connection_id
  WHERE carrier_id = 'LH'
  INTO TABLE @DATA(connections).
```

This retrieves the selected fields for records where the carrier ID is LH.

#### ⚠️ Why Should We Use WHERE?

Without a WHERE condition, a SELECT statement can retrieve all records visible to the current client.

This may affect application performance, especially when working with large database tables.

**Best Practices:**

- Retrieve only the required fields.
- Use WHERE conditions to filter records.
- Avoid unnecessary database reads.
- Avoid using `FIELDS *` when only a few columns are needed.

---

### 🔹 Complete ABAP SQL Example

The following example combines all three SELECT concepts.

#### 💻 ABAP Code

```abap
DATA airport_from_id TYPE /dmo/airport_from_id.
DATA airport_to_id   TYPE /dmo/airport_to_id.

* Example 1: Single Field from Single Record

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id
  WHERE carrier_id    = 'LH'
    AND connection_id = '0400'
  INTO @airport_from_id.

out->write( |Departure Airport: { airport_from_id }| ).


* Example 2: Multiple Fields from Single Record

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id, airport_to_id
  WHERE carrier_id    = 'LH'
    AND connection_id = '0400'
  INTO ( @airport_from_id, @airport_to_id ).

out->write( |From: { airport_from_id } To: { airport_to_id }| ).


* Example 3: Empty Result and SY-SUBRC

SELECT SINGLE
  FROM /dmo/connection
  FIELDS airport_from_id
  WHERE carrier_id    = 'XX'
    AND connection_id = '1234'
  INTO @airport_from_id.

IF sy-subrc = 0.

  out->write( 'Record found successfully!' ).

ELSE.

  out->write( 'No record found!' ).

ENDIF.
```

---

### 🔹 Key Takeaways

| Concept | Key Point |
|---|---|
| ABAP SQL | Used to work with database data. |
| SELECT | Retrieves database records. |
| SELECT SINGLE | Reads one record. |
| FROM | Specifies the data source. |
| FIELDS | Specifies the required columns. |
| WHERE | Filters records. |
| INTO | Stores retrieved data. |
| @ | Identifies ABAP variables. |
| SY-SUBRC = 0 | Successful result. |
| SY-SUBRC = 4 | Empty result. |

---

---

## 🔑 Final Note

The SELECT statement is one of the most important concepts in ABAP development.

It is used in reports, ALV programs, Module Pool programs, data retrieval, and many other SAP applications.

Understanding SELECT, WHERE, INTO, and SY-SUBRC provides a strong foundation for learning advanced ABAP SQL concepts.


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
