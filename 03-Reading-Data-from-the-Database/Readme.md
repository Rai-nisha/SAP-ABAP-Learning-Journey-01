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

# 📘 Investigating a Table Definition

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
# 📘 Implementing Basic SELECT statement.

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
# 📘 Working with CDS Views.

### 🔹 1. What are CDS Views?

CDS stands for **Core Data Services**.
ABAP CDS is a technology used to define reusable and semantically rich data models in SAP.
CDS Views allow us to retrieve, combine, and organize data from database tables or other CDS Views.

🔍 **In simple words:** Instead of writing the same SQL logic repeatedly in different ABAP programs, we can create a CDS View and reuse it whenever required.

#### 🔹 Advantages of CDS Views

- Reuse SQL logic in multiple ABAP programs.
- Retrieve related data using associations.
- Combine data using joins and unions.
- Perform calculations and aggregations.
- Use meaningful field names through aliases.
- Add semantic information using annotations.

---

### 🔹 2. ABAP Core Data Services (ABAP CDS)

ABAP CDS provides an infrastructure for defining and consuming data models in SAP.

Important terms:

| Term | Description |
|---|---|
| ABAP CDS | Technology for defining data models |
| CDS DDL | Language used to define CDS entities |
| CDS View Entity | A reusable data model |
| Annotations | Additional metadata for CDS Views |
| Associations | Define relationships between CDS entities |

CDS View definitions are created in Eclipse ADT as repository objects of type **Data Definition**.

---

### 🔹 3. Understanding CDS View Definition

A CDS View Entity is defined using the `DEFINE VIEW ENTITY` statement.

#### 💻 Example

```sql
@EndUserText.label: 'Connection Information'

DEFINE VIEW ENTITY /DMO/I_CONNECTION
  AS SELECT FROM /dmo/connection AS Connection
{
    KEY carrier_id,
    KEY connection_id,

        departure_airport,
        destination_airport
}
```

#### 🔍 Explanation

**1. Annotation**

```sql
@EndUserText.label: 'Connection Information'
```

- Annotations start with `@`.
- They provide additional information about the CDS View.
- This annotation defines a readable description.

**2. DEFINE VIEW ENTITY**

```sql
DEFINE VIEW ENTITY /DMO/I_CONNECTION
```

Defines the CDS View Entity name.

**3. AS SELECT FROM**

```sql
AS SELECT FROM /dmo/connection AS Connection
```

- `/dmo/connection` is the database table.
- `AS` defines an alias.
- `Connection` is the alias used inside the CDS definition.

**4. View Elements**

```sql
{
    KEY carrier_id,
    KEY connection_id,
        departure_airport,
        destination_airport
}
```

The curly brackets contain the fields exposed by the CDS View.

**5. KEY**

The `KEY` keyword identifies the key elements of the CDS View Entity.

**6. AS (Alias)**

```sql
carrier_id AS AirlineID
```

An alias provides a meaningful name to a field.

| Database Field | CDS Element |
|---|---|
| carrier_id | AirlineID |
| connection_id | ConnectionID |
| departure_airport | DepartureAirport |

---

### 🔹 4. Associations in CDS Views

An association defines a relationship between two CDS View Entities.

For example:

- Connection CDS View contains connection information.
- Carrier CDS View contains airline information.
- Both are related through Carrier ID.

#### 💻 Example

```sql
DEFINE VIEW ENTITY ZI_CONNECTION
  AS SELECT FROM zconnection AS Connection

  ASSOCIATION TO ZI_CARRIER AS _Airline
    ON Connection.carrier_id = _Airline.CarrierID

{
    KEY Connection.carrier_id,
    KEY Connection.connection_id,

        Connection.departure_airport,

        _Airline
}
```

#### 🔍 Explanation

**1. ASSOCIATION TO**

```sql
ASSOCIATION TO ZI_CARRIER AS _Airline
```

Defines a relationship with another CDS View Entity.

**2. ON Condition**

```sql
ON Connection.carrier_id = _Airline.CarrierID
```

Defines how the two CDS View Entities are related.

**3. Exposing the Association**

```sql
_Airline
```

Adding the association to the element list makes it available to consumers of the CDS View.

#### 🔍 Define vs Expose Association

- **Define Association:** Create a relationship between CDS entities.
- **Expose Association:** Make the relationship available to consumers.

---

### 🔹 5. Annotations in CDS Views

Annotations provide additional metadata to describe a CDS View and its elements.

Annotations always start with `@`.

There are two important types:

#### 5.1 Entity Annotations

Entity annotations are written before the `DEFINE VIEW ENTITY` statement.

💻 Example:

```sql
@EndUserText.label: 'Connection Information'
@AccessControl.authorizationCheck: #CHECK

DEFINE VIEW ENTITY ZI_CONNECTION
  AS SELECT FROM zconnection
{
    KEY carrier_id,
    KEY connection_id
}
```

🔍 These annotations describe the CDS View as a whole.

#### 5.2 Element Annotations

Element annotations are written inside the curly brackets, before individual view elements.

💻 Example:

```sql
DEFINE VIEW ENTITY ZI_CONNECTION
  AS SELECT FROM zconnection
{
    KEY carrier_id,

    @EndUserText.label: 'Connection Number'
    KEY connection_id
}
```

🔍 This annotation provides a description for the `connection_id` element.

### Difference Between Entity and Element Annotations

| Entity Annotations | Element Annotations |
|---|---|
| Written before view definition | Written inside `{ }` |
| Describe the entire CDS View | Describe individual elements |
| Apply to the view | Apply to specific fields |

---

### 🔹 6. Data Preview in Eclipse ADT

Data Preview allows us to display and analyze the records returned by a CDS View Entity.

#### Steps to Open Data Preview

1. Open the CDS View Entity in Eclipse ADT.
2. Right-click anywhere in the source code.
3. Select **Open With**.
4. Choose **Data Preview**.

**Shortcut:** Press `F8` while the cursor is inside the CDS definition.

#### Features of Data Preview

- Display records returned by the CDS View.
- Sort and filter data.
- Adjust displayed columns.
- Explore related data through associations.

#### Follow Association

To view related data:

1. Open Data Preview.
2. Right-click on a record.
3. Select **Follow Association**.
4. Choose the required association, for example `_Airline`.

ADT displays the related data from the associated CDS View Entity.

---

### 🔹 7. Where-Used List in Eclipse ADT

The Where-Used List helps us find development objects that directly use a particular database table.

#### Steps

1. Open the database table definition in ADT.
2. Right-click anywhere in the source code.
3. Select **Get Where-used List**.
4. ADT displays the development objects that use the table.

**Shortcut:** `Ctrl + Shift + G`

#### Example

Suppose the database table `ZEMPLOYEE` is used by:

- `ZI_EMPLOYEE`
- `ZI_EMPLOYEE_SALARY`
- `ZI_EMPLOYEE_DEPARTMENT`

The Where-Used List helps us identify these objects.

We can also apply filters to display specific object types, such as CDS Views.

---

### 🔹 8. Using CDS Views in ABAP SQL

ABAP SQL allows us to read data directly from a CDS View Entity using a SELECT statement.

#### 8.1 Reading Data from a Database Table

💻 Example:

```abap
SELECT FROM /dmo/connection
  FIELDS carrier_id,
         connection_id
  INTO TABLE @DATA(lt_connection).
```

#### 8.2 Reading Data from a CDS View

💻 Example:

```abap
SELECT FROM /DMO/I_Connection
  FIELDS AirlineID,
         ConnectionID,
         DepartureAirport,
         DestinationAirport
  INTO TABLE @DATA(lt_connection).
```

🔍 Important points:

- A CDS View Entity can be used as a data source in ABAP SQL.
- Use CDS element names in the `FIELDS` clause.
- Aliases defined in the CDS View are used instead of the original database field names.

#### Advantages

1. Reuse SQL logic defined in CDS Views.
2. Improve code readability.
3. Retrieve related data through associations.
4. Avoid repeating the same data retrieval logic.

---

### 🔹 9. Path Expressions in ABAP SQL

A path expression allows us to access fields from an associated CDS View Entity.

For example:

- `/DMO/I_Connection` contains connection information.
- `/DMO/I_Carrier` contains airline information.
- `_Airline` is the association name.
- `Name` is the airline name in the associated CDS View.

#### 💻 Example

```abap
SELECT FROM /DMO/I_Connection
  FIELDS AirlineID,
         ConnectionID,
         \_Airline-Name AS AirlineName
  INTO TABLE @DATA(lt_connection).
```

#### 🔍 Explanation

| Code | Description |
|---|---|
| `/DMO/I_Connection` | Main CDS View Entity |
| `\_Airline` | Association name |
| `Name` | Field from associated CDS View |
| `AS AirlineName` | Alias for the result field |

**Why use backslash (`\`)?**

The backslash is a mandatory prefix for association names in ABAP SQL path expressions.

It allows us to access elements from an associated CDS View Entity.

#### Example Output

| AirlineID | ConnectionID | AirlineName |
|---|---|---|
| AA | 001 | American Airlines |
| LH | 002 | Lufthansa |
| JL | 003 | Japan Airlines |

🔍 Using a path expression, we can retrieve related airline information without writing a separate SELECT statement.

---

### 🔹 10. Complete CDS View Workflow

1. Create database tables or use existing tables.
2. Create a CDS View Entity using Data Definition in ADT.
3. Define the data source using `SELECT FROM`.
4. Select the required fields.
5. Define associations to related CDS entities.
6. Add annotations to provide metadata.
7. Activate the CDS View.
8. Use Data Preview to analyze the data.
9. Consume the CDS View using ABAP SQL.

---

## ⚠️ 11. Common Mistakes

- Confusing database tables with CDS View Entities.
- Using original database field names instead of CDS element aliases in ABAP SQL.
- Forgetting to expose an association when consumers need it.
- Forgetting the backslash (`\`) in ABAP SQL path expressions.
- Confusing entity annotations with element annotations.
- Assuming that CDS key elements automatically enforce database uniqueness.

---

## 🔑 12. Key Takeaways

- CDS stands for Core Data Services.
- CDS DDL is used to define CDS entities.
- CDS View definitions are created as Data Definition objects in ADT.
- `DEFINE VIEW ENTITY` defines a CDS View Entity.
- `SELECT FROM` specifies the data source.
- `KEY` identifies key elements.
- `AS` defines aliases.
- Associations define relationships between CDS entities.
- Exposing an association makes it available to consumers.
- Annotations provide additional metadata.
- Data Preview helps analyze CDS View data.
- Where-Used List identifies objects that use a database table.
- ABAP SQL can read data from CDS View Entities.
- Path expressions retrieve related data through associations.

---


---

📚 **Learning Topic:** SAP ABAP – Database Table Definitions  
🎯 **Objective:** Understand database tables, keys, relationships, clients, and client handling in ABAP SQL.
