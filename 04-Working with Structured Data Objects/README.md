
# 📘 Working with Structured Data Objects

## 📚 Table of Contents

1. [Declaring a Structured Data Object](#-declaring-a-structured-data-object)
    - [Database Table](#-1-what-is-a-database-table)
2. [Structured Data Objects](#-structured-data-objects)

## 📚 Table of Contents

- [📘 Declaring a Structured Data Object](#-declaring-a-structured-data-object)
  - [1. What is a Structured Data Object?](#-1-what-is-a-structured-data-object)
  - [2. Components of a Structure](#-2-components-of-a-structure)
  - [3. Declaring a Structure Using an Existing CDS View](#-3-declaring-a-structure-using-an-existing-cds-view)
  - [4. Analyzing Structures in the Debugger](#-4-analyzing-structures-in-the-debugger)
  - [5. Structured Data Types](#-5-structured-data-types)
  - [6. Defining a Structure Using `TYPES`](#-6-defining-a-structure-using-types)
  - [7. Chain Statement](#-7-chain-statement)
  - [8. Nested Structures](#-8-nested-structures)
  - [9. Structured Constants](#-9-structured-constants)
  - [10. Structure vs Structured Type](#-10-structure-vs-structured-type)

- [📘 Structured Data Objects](#-structured-data-objects)
  - [1. What is a Structure?](#-1-what-is-a-structure)
  - [2. Accessing Structure Components](#-2-accessing-structure-components)
  - [3. Accessing Nested Structures](#-3-accessing-nested-structures)
  - [4. Filling a Structure Using `VALUE #( )`](#-4-filling-a-structure-using-value-)
  - [5. Copying Structures](#-5-copying-structures)
  - [6. Using Structures in ABAP SQL](#-6-using-structures-in-abap-sql)
  - [7. Using `FIELDS *`](#-7-using-fields-)
  - [8. `INTO CORRESPONDING FIELDS OF`](#-8-into-corresponding-fields-of)
  - [9. Inline Declaration in SELECT](#-9-inline-declaration-in-select)
  - [10. SQL JOINs in ABAP](#-10-sql-joins-in-abap)
  - [11. JOIN Conditions and Aliases](#-11-join-conditions-and-aliases)

- [🔑 Key Takeaways](#-key-takeaways)

---

## 📘 Declaring a Structured Data Object


### 📘 1. What is a Structured Data Object?

Until now, we have used simple variables to store individual values.

```abap
DATA lv_airport_from TYPE /dmo/airport_from_id.
DATA lv_airport_to   TYPE /dmo/airport_to_id.
```

Each variable stores a separate value. However, when working with flight data, multiple fields such as departure airport, arrival airport, and airline ID belong together.

ABAP provides **structures** to group related fields into a single data object.

🔍 A structure is a data object that contains multiple components, each with its own name and data type.

### 🔹 Simple Variables vs Structure

- **Simple variables:** Store individual values separately.
- **Structure:** Groups multiple related fields into one data object.

---

### 📘 2. Components of a Structure

A structure consists of multiple components (fields).

For example, a flight connection may contain:

| Component | Description |
|---|---|
| Airline ID | Identifies the airline |
| Connection ID | Identifies the flight connection |
| Departure Airport | Starting airport |
| Arrival Airport | Destination airport |
| Flight Date | Date of the flight |

Each component has its own name and data type.

💻 Example of accessing structure components:

```abap
connection-airline_id
connection-connection_id
connection-airport_from_id
```

🔍 The hyphen (`-`) is used to access individual components of a structure.

---

### 📘 3. Declaring a Structure Using an Existing CDS View

ABAP allows us to use an existing CDS view as the data type of a structure.

💻 Example:

```abap
DATA connection_full TYPE /DMO/I_Connection.
```

🔍 Explanation:

- `DATA` – declares a data object.
- `connection_full` – name of the structure variable.
- `TYPE` – specifies the data type.
- `/DMO/I_Connection` – existing CDS view used as the data type.

The CDS view already defines the components and their data types. Therefore, we don't need to declare each component manually.

---

### 📘 4. Analyzing Structures in the Debugger

The ABAP Debugger helps us inspect the components and values of a structured data object.

### 🔹 Method 1: Variable Preview (Mouse-Over)

- Place the cursor over the variable name in the source code.
- Wait for the variable preview to appear.
- Inspect the structure and its component values.

### 🔹 Method 2: Variables View

- Double-click the variable name in the source code or enter it in the Variables view.
- Expand the structure node.
- View the individual components and their values.

🔍 The debugger helps us understand how data is stored and changed during program execution.

---

### 📘 5. Structured Data Types

A structured data type defines the components of a structure and their respective data types.

A structured type acts as a blueprint. We can use it to declare structured data objects.

#### 🔹 Global Structured Type

A global structure type is a reusable type defined as a repository object in SAP.

💻 Example:

```abap
DATA message TYPE symsg.
```

🔍 Explanation:

- `SYMSG` – global structured type.
- `message` – structured data object.

The structure `SYMSG` contains predefined components for message information.

#### 🔹 Navigate to a Global Structure Type in ADT

- Press **F2** to display the type details.
- Press **F3** to navigate to its definition.

ADT allows us to inspect the component names, technical types, and descriptions.

---

### 📘 6. Defining a Structure Using `TYPES`

We can define our own structured data type in an ABAP program using the `TYPES` statement.

💻 Example:

```abap
TYPES BEGIN OF st_connection.

  TYPES airport_from_id TYPE /dmo/airport_from_id.
  TYPES airport_to_id   TYPE /dmo/airport_to_id.
  TYPES carrier_name    TYPE /dmo/carrier_name.

TYPES END OF st_connection.

DATA connection TYPE st_connection.
```

🔍 Explanation:

| Statement | Description |
|---|---|
| `TYPES` | Defines a data type |
| `BEGIN OF` | Starts the structure definition |
| `st_connection` | Name of the structured type |
| `airport_from_id` | First component |
| `airport_to_id` | Second component |
| `carrier_name` | Third component |
| `END OF` | Ends the structure definition |
| `DATA connection TYPE st_connection` | Declares a variable using the structure type |

Here, `st_connection` defines the structure, while `connection` is the data object that can store actual values.

#### 🔹 Assigning Values to Structure Components

💻 Example:

```abap
connection-airport_from_id = 'JFK'.
connection-airport_to_id   = 'LHR'.
connection-carrier_name    = 'Lufthansa'.
```

🔍 We use the structure name followed by a hyphen and the component name to assign values.

---

### 📘 7. Chain Statement

ABAP allows us to define a structured type using a compact syntax called a chain statement.

💻 Example:

```abap
TYPES: BEGIN OF st_connection,
         airport_from_id TYPE /dmo/airport_from_id,
         airport_to_id   TYPE /dmo/airport_to_id,
         carrier_name    TYPE /dmo/carrier_name,
       END OF st_connection.

DATA connection TYPE st_connection.
```

🔍 Explanation:

- `TYPES:` – starts a chain statement.
- The colon (`:`) allows multiple related declarations to be grouped.
- Commas separate the chained declarations.
- The period (`.`) ends the statement.

⚠️ Chain statements are supported in ABAP, but modern ABAP generally favors clear and readable code. Chaining is best used for closely related statements.

---

### 📘 8. Nested Structures

A nested structure is a structure that contains another structure as one of its components.

💻 Example:

```abap
TYPES: BEGIN OF st_nested,
         airline_id    TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
         flight_date   TYPE /dmo/flight_date,
         message       TYPE symsg,
       END OF st_nested.

DATA connection TYPE st_nested.
```

🔍 Explanation:

- `airline_id` – simple component.
- `connection_id` – simple component.
- `flight_date` – simple component.
- `message` – structured component because its type `SYMSG` is itself a structure.

#### 🔹 Accessing Nested Components

💻 Example:

```abap
connection-message-msgty = 'E'.
```

🔍 Explanation:

- `connection` – main structure.
- `message` – nested structure.
- `msgty` – component inside the nested structure.

Multiple hyphens can be used to access components inside nested structures.

---

### 📘 9. Structured Constants

ABAP also supports structured constants.

A constant is a value that cannot be changed after its definition.

💻 Example:

```abap
CONSTANTS:
  BEGIN OF lc_message,
    msgty TYPE symsg-msgty VALUE 'E',
    msgid TYPE symsg-msgid VALUE '00',
  END OF lc_message.
```

🔍 Explanation:

- `CONSTANTS` – declares constant data.
- `lc_message` – name of the structured constant.
- `BEGIN OF` and `END OF` – define the structure.
- `msgty` and `msgid` – components of the constant.
- `VALUE` – assigns the initial constant values.

⚠️ The `VALUE` addition is mandatory when defining constants because their values must be assigned during declaration.

#### 🔹 Accessing Constant Components

💻 Example:

```abap
lc_message-msgty
lc_message-msgid
```

The values of these constant components cannot be changed after declaration.

---

### 📘 10. Structure vs Structured Type

| Concept | Description |
|---|---|
| Structured Type | Defines the components and their data types |
| Structured Data Object | Stores actual values using the defined structure |
| Component | Individual field inside a structure |
| Nested Structure | Structure containing another structure |

💡 Example:

```abap
TYPES: BEGIN OF st_connection,
         airport_from_id TYPE /dmo/airport_from_id,
         airport_to_id   TYPE /dmo/airport_to_id,
       END OF st_connection.

DATA connection TYPE st_connection.
```

- `st_connection` is the structured type (blueprint).
- `connection` is the structured data object (variable).
- `airport_from_id` and `airport_to_id` are components.

---

### 🔑 Key Takeaways

- A structure groups multiple related fields into one data object.
- Each component has its own name and data type.
- Existing CDS views and global structure types can be used to declare structures.
- `TYPES` is used to define structured data types.
- `DATA` is used to declare structured data objects.
- The hyphen (`-`) is used to access structure components.
- A nested structure contains another structure as a component.
- Structured constants are defined using `CONSTANTS` and require `VALUE`.

---

## 📘 Structured Data Objects

### 🔹 1. What is a Structure?

A structure is a group of related fields stored together under a single variable name.

For example, flight connection information can contain:

- Departure Airport
- Destination Airport
- Airline Name

Instead of declaring separate variables for each field, we can combine them into a single structure.

#### 💻 Declaring a Structure

```abap
TYPES: BEGIN OF st_connection,
         airport_from_id TYPE /dmo/airport_from_id,
         airport_to_id   TYPE /dmo/airport_to_id,
         carrier_name    TYPE /dmo/carrier_name,
       END OF st_connection.

DATA connection TYPE st_connection.
```

🔍 **Explanation:**

- `TYPES` defines a new structure type.
- `BEGIN OF` and `END OF` define the structure.
- Each field inside the structure is called a component.
- `DATA connection TYPE st_connection` creates a data object using this structure type.

---

### 🔹 2. Accessing Structure Components

To access a component of a structure, use a hyphen (`-`) between the structure name and the component name.

#### 💻 Example

```abap
connection-airport_from_id = 'ABC'.
connection-airport_to_id   = 'XYZ'.
connection-carrier_name    = 'My Airline'.
```

🔍 **Explanation:**

- `connection-airport_from_id` accesses the departure airport field.
- `connection-airport_to_id` accesses the destination airport field.
- `connection-carrier_name` accesses the airline name field.

**Syntax:**

```abap
structure_name-component_name
```

Components can be used in assignments, method calls, `SELECT` statements and other operand positions.

---

### 🔹 3. Accessing Nested Structures

A structure can contain another structure inside it. This is called a nested structure.

#### 💻 Example

```abap
connection_nested-message-msgty = 'E'.
connection_nested-message-msgid = 'ABC'.
connection_nested-message-msgno = '123'.
```

🔍 **Explanation:**

- `connection_nested` is the main structure.
- `message` is a nested structure.
- `msgty`, `msgid` and `msgno` are components inside the nested structure.

**Syntax:**

```abap
main_structure-substructure-component
```

We use the hyphen (`-`) repeatedly to access components inside nested structures.

---

### 🔹 4. Filling a Structure Using `VALUE #( )`

Instead of assigning values to each component separately, we can fill a structure using the `VALUE #( )` expression.

#### 💻 Example

```abap
connection = VALUE #( airport_from_id = 'ABC'
                      airport_to_id   = 'XYZ'
                      carrier_name    = 'My Airline' ).
```

🔍 **Explanation:**

- `VALUE` creates a structure with the specified values.
- `#` allows ABAP to determine the type from the target variable.
- Inside the parentheses, we specify the components and their values.

#### 🔹 Clearing a Structure Using `VALUE #( )`

```abap
connection = VALUE #( ).
```

This resets all components to their initial values.

It has the same effect as:

```abap
CLEAR connection.
```

⚠️ When assigning a new `VALUE #( )` to an existing structure, its previous contents are cleared and replaced with the new values.

---

### 🔹 5. Copying Structures

We can copy the contents of one structure into another structure.

#### 💻 Direct Assignment

```abap
connection_nested = connection.
```

🔍 Direct assignment copies data based on the component positions when the structure types are compatible.

⚠️ If structures have different layouts, the copied data may end up in incorrect components even if the assignment is syntactically valid.

#### 💻 Using `CORRESPONDING #( )`

```abap
connection_nested = CORRESPONDING #( connection ).
```

🔍 **Explanation:**

`CORRESPONDING #( )` copies data between structures by matching component names rather than component positions.

#### 🔹 Important Rules

- Component names must match.
- Components can be in different positions.
- ABAP attempts type conversion if the types differ.
- Components without matching names remain initial.

🔑 `CORRESPONDING #( )` is generally safer when copying data between structures with different layouts.

---

### 🔹 6. Using Structures in ABAP SQL

When retrieving data using a `SELECT` statement, the selected fields must be compatible with the target structure.

#### 💻 Example

```abap
SELECT FROM /DMO/I_Connection
  FIELDS DepartureAirport,
         DestinationAirport,
         \_Airline-Name
  INTO @connection.
```

🔍 The selected fields are assigned to the target structure from left to right.

The number, order and compatible types of the selected fields must match the target structure.

⚠️ If the selected fields do not match the target structure, a runtime error can occur.

---

### 🔹 7. Using `FIELDS *`

We can select all fields from a CDS view or database table using `*`.

#### 💻 Example

```abap
DATA connection TYPE /DMO/I_Connection.

SELECT FROM /DMO/I_Connection
  FIELDS *
  INTO @connection.
```

🔍 **Explanation:**

- `FIELDS *` selects all fields exposed by the data source.
- The target structure is typed using the CDS view itself.
- This helps ensure the target structure matches the selected fields.

⚠️ Selecting all fields may affect performance if unnecessary data is retrieved.

🔑 Use this approach when the data source contains a small number of fields and all of them are required.

---

### 🔹 8. `INTO CORRESPONDING FIELDS OF`

This addition assigns selected database fields to structure components with matching names.

#### 💻 Example

```abap
SELECT FROM /DMO/I_Connection
  FIELDS DepartureAirport,
         DestinationAirport
  INTO CORRESPONDING FIELDS OF @connection.
```

🔍 ABAP matches fields by their names instead of their positions.

#### 🔹 Using Aliases with `AS`

If the selected field name is different from the target structure component name, we can use an alias.

```abap
SELECT FROM /DMO/I_Connection
  FIELDS DepartureAirport AS airport_from_id
  INTO CORRESPONDING FIELDS OF @connection.
```

🔍 `AS` provides an alternative name for the selected field so that it matches the target structure component.

---

### 🔹 9. Inline Declaration in SELECT

ABAP can automatically create a target data object based on the selected fields.

#### 💻 Example

```abap
SELECT FROM /DMO/I_Connection
  FIELDS DepartureAirport,
         DestinationAirport
  INTO TABLE @DATA(connection_inline).
```

🔍 **Explanation:**

- `@DATA(connection_inline)` automatically declares the target.
- The field names and types are derived from the selected fields.
- We don't need to define the structure manually.

⚠️ Inline declarations are supported after `INTO`, but not after `INTO CORRESPONDING FIELDS OF`.

---

### 🔹 10. SQL JOINs in ABAP

A JOIN combines data from two or more database tables based on a related field.

For example:

- `/DMO/CONNECTION` contains flight connection information and airport IDs.
- `/DMO/AIRPORT` contains airport details and names.

Using a JOIN, we can retrieve the connection information along with the airport name in one SQL statement.

#### 🔹 Components of a JOIN

**1. Data Sources**

The tables or views that we want to combine.

**2. Join Condition (`ON`)**

Specifies how records from the two data sources are related.

**3. Join Type**

Determines which records are included in the result.

| Join Type | Description |
|---|---|
| `INNER JOIN` | Returns only matching records from both sources. |
| `LEFT OUTER JOIN` | Returns all records from the left source and matching records from the right. |
| `RIGHT OUTER JOIN` | Returns all records from the right source and matching records from the left. |
| `CROSS JOIN` | Returns every possible combination of records. |

---

### 🔹 11. JOIN Conditions and Aliases

#### 💻 Example of a JOIN Condition

```abap
ON c~airport_from_id = f~airport_id
```

🔍 This condition matches the departure airport ID from the connection data with the airport ID from the airport table.

#### 🔹 Table Aliases

Aliases provide short names for database tables or views.

| Alias | Meaning |
|---|---|
| `c` | Connection table |
| `f` | Departure airport table |
| `t` | Destination airport table |

#### 💻 Example

```abap
FROM /DMO/CONNECTION AS c
LEFT OUTER JOIN /DMO/AIRPORT AS f
```

🔍 We can use aliases instead of writing full table names repeatedly.

The tilde (`~`) separates the alias from the field name.

```abap
FIELDS c~airport_from_id,
       f~name
```

---

### 🔹 12. Nested JOINs

A flight connection contains both a departure airport and a destination airport.

Both airport details are stored in the same database table `/DMO/AIRPORT`.

To retrieve both airport names, we can join the airport table twice using different aliases.

| Alias | Purpose |
|---|---|
| `f` | Departure airport (From) |
| `t` | Destination airport (To) |

🔍 Different aliases allow us to use the same database table twice in one SQL statement and distinguish between the two airport records.

---

### 🔑 Key Takeaways

- A structure groups related fields under one data object.
- Use `-` to access structure components.
- Nested structures can be accessed using multiple component selectors.
- `VALUE #( )` fills a structure with values.
- `CORRESPONDING #( )` copies values based on matching component names.
- `INTO CORRESPONDING FIELDS OF` assigns database fields by matching names.
- `@DATA(...)` can automatically declare a target structure.
- SQL JOINs combine data from related database tables.
- `ON` defines the relationship between data sources.
- Aliases make SQL statements easier to read.
- Nested JOINs allow the same table to be used more than once.

---

