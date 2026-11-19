
# 📘 Working with Structured Data Objects

## 📚 Table of Contents

1. [Declaring a Structured Data Object](#-declaring-a-structured-data-object)
    - [Database Table](#-1-what-is-a-database-table)
2. [Working with Structured Data Objects](#-working-with-structured-data-objects)

---

## 📘 Declaring a Structured Data Object

### 🎯 Objective
- Understand what a structured data object is.
- Declare and use structured data objects in ABAP.
- Define structured data types using `TYPES`.
- Understand nested structures and structured constants.

---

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

## 📘 Working with Structured Data Objects


---

📚 **Learning Source:** SAP Learning – Declaring a Structured Data Object
