# 📘 Implementing Database Updates Using Business Objects

## 📑 Table of Contents

1. [Analyzing a Business Object](#-1.-analyzing-a-business-object)
   - [What is a Business Object?](#-what-is-a-business-object)
   - [Behavior Definition](#-behavior-definition)
   - [Behavior Implementation](#-behavior-implementation)
   - [Managed vs Unmanaged](#-managed-vs-unmanaged-implementation)
   - [Behavior Pool](#-behavior-pool)
   - [Validations, Determinations and Actions](#-validations-determinations-and-actions)
   - [BO Projections and BO Interfaces](#-bo-projections-and-bo-interfaces)
2. [Using Entity Manipulation Language (EML)](#-2-using-entity-manipulation-language-eml)
   - [What is EML?](#-what-is-eml)
   - [EML Data Types](#-eml-data-types)
   - [READ ENTITIES](#-read-entities)
   - [Understanding %control and %is_draft](#-understanding-control-and-is_draft)
   - [MODIFY ENTITIES](#-modify-entities)
   - [CREATE and DELETE](#-create-and-delete)
   - [Transactional Buffer](#-transactional-buffer)
   - [COMMIT ENTITIES](#-commit-entities)
3. [Important EML Statements](#-3-important-eml-statements)
4. [Key Takeaways](#-4-key-takeaways)

---

# 1. 📘 Analyzing a Business Object

## 🔹 What is a Business Object?

A **Business Object (BO)** represents a real-world business entity in SAP RAP (RESTful Application Programming Model).

Examples:
- Travel Agency
- Customer
- Employee
- Flight
- Purchase Order

A Business Object mainly consists of two important components:

| Component | Purpose |
|---|---|
| CDS View Entity | Defines the structure and fields of the Business Object |
| Behavior Definition | Defines the operations that can be performed on the Business Object |

🔍 **Example:**

A Travel Agency Business Object may contain:

- Agency ID
- Agency Name
- Country
- Email
- Phone Number

The CDS View defines these fields, while the Behavior Definition specifies whether users can create, update, or delete agency records.

## 🔹 Behavior Definition

A Behavior Definition describes what operations are allowed on a Business Object.

### Standard Operations

| Operation | Meaning | Example |
|---|---|---|
| Create | Insert new data | Add a new travel agency |
| Update | Modify existing data | Change agency name |
| Delete | Remove existing data | Delete an agency |

Apart from standard operations, it can define validations, determinations, and actions.

### 🔹 Validations

Validations check whether the entered data is correct.

Example:
- Agency Name should not be empty.
- Agency ID should be valid.

### 🔹 Determinations

Determinations automatically calculate or modify data when a particular condition or event occurs.

Example:

Automatically assign a default country when a new agency is created.

### 🔹 Actions

Actions are custom operations created according to business requirements.

Examples:
- Approve a Purchase Order.
- Cancel a Flight.
- Confirm a Travel Booking.

## 🔹 Behavior Implementation

Behavior Implementation contains the actual ABAP code that executes the business logic defined in the Behavior Definition.

| Behavior Definition | Behavior Implementation |
|---|---|
| Defines what should happen | Defines how it should happen |
| Declares validations | Implements validation logic |
| Declares determinations | Implements determination logic |
| Declares actions | Implements action logic |

## 🔹 Managed vs Unmanaged Implementation

SAP RAP provides two implementation approaches.

### 1. Managed Implementation

In Managed RAP, the RAP framework handles standard operations automatically.

- Create
- Update
- Delete

The developer mainly implements custom business logic such as validations, determinations, and actions.

### 2. Unmanaged Implementation

In Unmanaged RAP, the developer is responsible for implementing the standard operations.

- Create
- Update
- Delete

| Managed | Unmanaged |
|---|---|
| RAP runtime handles standard CRUD operations | Developer handles standard CRUD operations |
| Less manual coding | More manual coding |
| Suitable for standard database scenarios | Suitable for custom or legacy scenarios |

## 🔹 Behavior Pool

A Behavior Pool is a global ABAP class that contains the behavior implementation of a Business Object.

The Behavior Definition connects to the behavior pool using:

```abap
managed implementation in class ZBP_R_AGENCY unique;
```

🔍 Explanation:

- `managed` – Uses managed implementation.
- `implementation` – Specifies the implementation class.
- `ZBP_R_AGENCY` – Name of the behavior pool class.
- `unique` – Defines a unique behavior pool for the behavior definition.

The actual implementation logic is written in local classes inside the global behavior pool class.

In Eclipse ADT, you can access these local classes using the **Local Types** tab.

## 🔹 BO Projections and BO Interfaces

In SAP RAP, Business Objects should generally be consumed through BO Projections or BO Interfaces rather than directly.

### 1. BO Projection

A Business Object Projection provides a customized or restricted view of the original Business Object.

It specifies which fields and operations should be available through a particular service.

Example:

Original Business Object contains:

- Agency ID
- Agency Name
- Country
- Email
- Phone Number
- Address

A Fiori application may only need:

- Agency ID
- Agency Name
- Country

A BO Projection exposes the required fields and operations for that application.

**Main Purpose:** Used by Business Services, such as OData services for SAP Fiori applications.

### 2. BO Interface

A Business Object Interface provides stable access to a Business Object.

It is typically released for reuse by other software components.

**Main Purpose:** Used by ABAP code to access Business Objects through EML.

| BO Projection | BO Interface |
|---|---|
| Used by Business Services | Used by ABAP consumers |
| Provides service-specific access | Provides stable access |
| Customizes exposed data and operations | Supports reuse across software components |

### 🔹 Identifying BO Projections and BO Interfaces

You can identify them through their Behavior Definitions.

| Object | Keyword |
|---|---|
| BO Definition | Standard Behavior Definition |
| BO Projection | `projection` |
| BO Interface | `interface` |

### 🔹 CDS View Definitions

Normal CDS View Entity:

```abap
as select from
```

CDS Projection View:

```abap
as projection on
```

For newer SAP releases, provider contracts identify their purpose:

| Provider Contract | Purpose |
|---|---|
| `transactional_interface` | BO Interface |
| `transactional_query` | BO Projection |

### 🔹 SAP Naming Conventions

| Prefix | Meaning |
|---|---|
| `R_` | Root / Business Object |
| `I_` | Interface |
| `C_` | Consumption / Projection |

Examples:

- `R_Agency` – Business Object
- `I_Agency` – Business Object Interface
- `C_Agency` – Business Object Projection

---

# 2. 📘 Using Entity Manipulation Language (EML)

## 🔹 What is EML?

**Entity Manipulation Language (EML)** is a set of ABAP statements used to read and manipulate data through RAP Business Objects.

Using EML, we can perform CRUD operations.

CRUD stands for:

- Create
- Read
- Update
- Delete

### 🔹 EML Statements

EML mainly uses two statements:

| Statement | Purpose |
|---|---|
| `READ ENTITIES` | Read Business Object data |
| `MODIFY ENTITIES` | Create, Update, and Delete data |

🔍 Important:

- Use `READ ENTITIES` to retrieve data.
- Use `MODIFY ENTITIES` for modifications.

## 🔹 EML Data Types

EML uses special automatically generated data types called **Derived Behavior Definition Types**.

These types are created based on the Business Object's Behavior Definition.

We declare them using the `TYPE TABLE FOR` addition.

### Important EML Data Types

| Data Type | Purpose |
|---|---|
| `TABLE FOR READ IMPORT` | Stores keys required for reading |
| `TABLE FOR READ RESULT` | Stores records returned by READ |
| `TABLE FOR UPDATE` | Stores data to be updated |
| `TABLE FOR CREATE` | Stores data to be created |
| `TABLE FOR DELETE` | Stores keys of records to be deleted |

General syntax:

```abap
DATA variable_name TYPE TABLE FOR operation
    BehaviorDefinition\EntityAlias.
```

Example:

```abap
DATA agencies_input TYPE TABLE FOR READ IMPORT
    ZI_AGENCY\Agency.
```

Here:
- `ZI_AGENCY` – Behavior Definition name.
- `Agency` – Entity alias.
- `READ IMPORT` – Type of operation.

## 🔹 READ IMPORT and READ RESULT

These two types are used when reading Business Object data.

### 1. TABLE FOR READ IMPORT

Contains the key fields of the Business Object.

Example:

```abap
DATA agencies_input TYPE TABLE FOR READ IMPORT
    ZI_AGENCY\Agency.
```

Suppose we want to read Agency ID 101.

```abap
agencies_input = VALUE #(
    ( AgencyID = '101' )
).
```

The READ IMPORT table also contains special fields such as `%is_draft` and `%control`.

### 2. TABLE FOR READ RESULT

Stores the records returned by the READ statement.

```abap
DATA agencies_result TYPE TABLE FOR READ RESULT
    ZI_AGENCY\Agency.
```

It contains the fields of the Business Object.

🔍 **Simple Difference:**

| READ IMPORT | READ RESULT |
|---|---|
| Input table | Output table |
| Contains record keys | Contains retrieved data |
| Identifies which records to read | Stores the returned records |

## 🔹 Understanding %control and %is_draft

### 1. %control

`%control` is a generated structure that indicates which fields participate in an EML operation.

Example:

If you want to update only the Agency Name, the Name field is marked as relevant for the update.

### 2. %is_draft

`%is_draft` identifies whether the operation works with active or draft data.

| Value | Meaning |
|---|---|
| Initial / Space | Active data |
| `if_abap_behv=>mk-on` | Draft data |

## 🔹 READ ENTITIES

`READ ENTITIES` is used to retrieve data from a Business Object.

### General Syntax

```abap
READ ENTITIES OF BehaviorDefinition
    ENTITY EntityAlias
    ALL FIELDS
    WITH input_table
    RESULT DATA(result_table).
```

### Example: Reading All Fields

```abap
DATA agencies_input TYPE TABLE FOR READ IMPORT
    ZI_AGENCY\Agency.

DATA agencies_result TYPE TABLE FOR READ RESULT
    ZI_AGENCY\Agency.

agencies_input = VALUE #(
    ( AgencyID = '101' )
).

READ ENTITIES OF ZI_AGENCY
    ENTITY Agency
    ALL FIELDS
    WITH agencies_input
    RESULT DATA(agencies_result).
```

🔍 Explanation:

| Code | Meaning |
|---|---|
| `READ ENTITIES OF` | Starts the read operation |
| `ZI_AGENCY` | Behavior Definition name |
| `ENTITY Agency` | Entity alias |
| `ALL FIELDS` | Reads all fields |
| `WITH agencies_input` | Provides the record keys |
| `RESULT DATA(...)` | Stores the retrieved records |

### 🔹 Reading Selected Fields

If you only need specific fields, use `FIELDS`.

```abap
READ ENTITIES OF ZI_AGENCY
    ENTITY Agency
    FIELDS ( Name Country )
    WITH agencies_input
    RESULT DATA(agencies_result).
```

This reads only the requested non-key fields, along with the key fields.

⚠️ Important:

Unlike a SELECT statement, the field list in EML is not comma-separated.

```abap
FIELDS ( Name Country )
```

Key fields are always returned, even when they are not mentioned in the FIELDS list.

## 🔹 MODIFY ENTITIES

`MODIFY ENTITIES` is used to create, update, and delete Business Object data.

### 1. UPDATE – Updating Existing Data

To update data, use `TABLE FOR UPDATE`.

Example:

```abap
DATA agencies_update TYPE TABLE FOR UPDATE
    ZI_AGENCY\Agency.

agencies_update = VALUE #(
    ( AgencyID = '101'
      Name     = 'ABC International Travels' )
).

MODIFY ENTITIES OF ZI_AGENCY
    ENTITY Agency
    UPDATE FIELDS ( Name )
    WITH agencies_update.
```

🔍 Explanation:

| Code | Meaning |
|---|---|
| `TABLE FOR UPDATE` | Declares the update input table |
| `UPDATE` | Specifies the update operation |
| `FIELDS ( Name )` | Specifies the field to update |
| `WITH agencies_update` | Provides the updated data |

The UPDATE operation initially changes the transactional buffer.

### 2. CREATE – Creating New Data

To create a new record, use `TABLE FOR CREATE`.

```abap
DATA agencies_create TYPE TABLE FOR CREATE
    ZI_AGENCY\Agency.

agencies_create = VALUE #(
    ( AgencyID = '104'
      Name     = 'New Travel Agency'
      Country  = 'India' )
).

MODIFY ENTITIES OF ZI_AGENCY
    ENTITY Agency
    CREATE FIELDS ( AgencyID Name Country )
    WITH agencies_create.
```

🔍 Explanation:

- `TABLE FOR CREATE` – Declares the input table.
- `CREATE` – Specifies the create operation.
- `FIELDS` – Specifies the fields to create.
- `WITH` – Provides the new record.

### 3. DELETE – Deleting Existing Data

To delete a record, use `TABLE FOR DELETE`.

```abap
DATA agencies_delete TYPE TABLE FOR DELETE
    ZI_AGENCY\Agency.

agencies_delete = VALUE #(
    ( AgencyID = '104' )
).

MODIFY ENTITIES OF ZI_AGENCY
    ENTITY Agency
    DELETE FROM agencies_delete.
```

🔍 Explanation:

- `TABLE FOR DELETE` – Stores the keys of records to delete.
- `DELETE FROM` – Performs the delete operation.

⚠️ CREATE, UPDATE, and DELETE must be allowed by the Business Object Interface.

## 🔹 Transactional Buffer

When you execute `MODIFY ENTITIES`, the changes are initially stored in the RAP transactional buffer.

They are not immediately saved permanently in the database.

Think of the transactional buffer as a temporary working area where RAP collects changes before saving them.

### 🔹 RAP Save Process

1. Execute `MODIFY ENTITIES`.
2. Changes are placed in the transactional buffer.
3. Execute `COMMIT ENTITIES`.
4. RAP triggers the save sequence.
5. Changes are persisted in the database.

## 🔹 COMMIT ENTITIES

When using EML outside the Behavior Implementation, use `COMMIT ENTITIES` to trigger the save sequence.

Example:

```abap
COMMIT ENTITIES.
```

⚠️ Important Rules:

- Outside Behavior Implementation: Use `COMMIT ENTITIES` when you want to save the changes.
- Inside Behavior Implementation: `COMMIT ENTITIES` is neither necessary nor allowed.

---

# 3. 📘 Important EML Statements

| Statement | Purpose |
|---|---|
| `READ ENTITIES` | Read Business Object data |
| `MODIFY ENTITIES` | Modify Business Object data |
| `CREATE` | Create new records |
| `UPDATE` | Update existing records |
| `DELETE FROM` | Delete records |
| `ALL FIELDS` | Read all fields |
| `FIELDS ( ... )` | Specify selected fields |
| `WITH` | Provides input data |
| `RESULT DATA(...)` | Stores retrieved data |
| `COMMIT ENTITIES` | Triggers the RAP save sequence |

---

# 4. 🔑 Key Takeaways

### Business Object

- A Business Object represents a real-world business entity.
- CDS View Entity defines the data structure.
- Behavior Definition defines allowed operations.
- Behavior Implementation contains the actual ABAP logic.
- Managed RAP handles standard CRUD operations.
- Unmanaged RAP requires the developer to implement standard operations.
- BO Projections are used for Business Services.
- BO Interfaces provide stable access for ABAP consumers.

### Entity Manipulation Language (EML)

- EML is used to manipulate RAP Business Object data.
- `READ ENTITIES` retrieves data.
- `MODIFY ENTITIES` performs Create, Update, and Delete operations.
- READ IMPORT contains the keys used for reading.
- READ RESULT contains the retrieved records.
- `%control` indicates which fields participate in an operation.
- `%is_draft` identifies active or draft data.
- `COMMIT ENTITIES` triggers the save sequence outside Behavior Implementation.

---

**📚 Learning Resources**

- [SAP Learning – ABAP RESTful Application Programming Model](https://learning.sap.com/)
- [SAP ABAP Keyword Documentation](https://help.sap.com/doc/abapdocu_latest_index_htm/latest/en-US/index.htm)
