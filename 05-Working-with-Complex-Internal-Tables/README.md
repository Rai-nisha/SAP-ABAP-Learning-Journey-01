# 📘 Complex Internal Tables in ABAP

## 📚 Topics Covered

1. [📘 Declaring a Complex Internal Table](#-1-declaring-a-complex-internal-table)
   - [What is an Internal Table?](#-what-is-an-internal-table)
   - [Simple Internal Table vs. Complex Internal Table](#-simple-internal-table-vs-complex-internal-table)
   - [Scalar and Structured Data Types](#-what-are-scalar-and-structured-data-types)
   - [Types of Internal Tables](#-types-of-internal-tables)
   - [Unique and Non-Unique Keys](#-unique-and-non-unique-keys)
   - [Primary Key and Secondary Key](#-primary-key-and-secondary-key)
   - [Local and Global Table Types](#-local-and-global-table-types)

2. [📘 Working with Complex Internal Tables](#-2-working-with-complex-internal-tables)
   - [Filling Complex Internal Tables](#-filling-complex-internal-tables)
   - [Accessing Complex Internal Tables](#-accessing-complex-internal-tables)
   - [Modifying Complex Internal Tables](#-modifying-complex-internal-tables)
   - [Complex Internal Tables in ABAP SQL](#-complex-internal-tables-in-abap-sql)

3. [📘 Quick Revision](#-3-quick-revision)

4. [⚠️ Common Mistakes to Avoid](#️-4-common-mistakes-to-avoid)

5. [🔑 Key Takeaways](#-5-key-takeaways)

6. [🎯 Practice in Eclipse ADT](#-6-practice-in-eclipse-adt)

---

# 📘 1. Declaring a Complex Internal Table

## 🔹 What is an Internal Table?

An internal table is a temporary table stored in the memory of an ABAP program.

It is used to store multiple records and process data during program execution.

Think of an internal table like an Excel sheet:

- Rows represent records.
- Columns represent fields.
- Each row contains one record.

## 🔹 Simple Internal Table vs. Complex Internal Table

### 1. Simple Internal Table

A simple internal table contains only one field (column) in each row.

💻 **Example:**

```abap
DATA numbers TYPE TABLE OF i.

APPEND 10 TO numbers.
APPEND 20 TO numbers.
APPEND 30 TO numbers.
```

🔍 **Explanation:**

The internal table `numbers` contains only one column with integer values.

| Value |
|---:|
| 10 |
| 20 |
| 30 |

### 2. Complex Internal Table

A complex internal table contains multiple fields (columns) in each row.

💻 **Example:**

```abap
TYPES: BEGIN OF st_connection,
         carrier_id      TYPE /dmo/carrier_id,
         connection_id   TYPE /dmo/connection_id,
         airport_from_id TYPE /dmo/airport_from_id,
         airport_to_id   TYPE /dmo/airport_to_id,
       END OF st_connection.

DATA connections TYPE TABLE OF st_connection.
```

🔍 **Explanation:**

Here, each row contains four fields:

- `carrier_id` – Airline ID.
- `connection_id` – Flight connection number.
- `airport_from_id` – Departure airport.
- `airport_to_id` – Destination airport.

| Carrier ID | Connection ID | From | To |
|---|---|---|---|
| SQ | 0001 | SFO | SIN |
| JL | 0408 | FRA | NRT |

**Key difference:** A simple internal table has one field per row, whereas a complex internal table has multiple fields per row.

---

## 🔹 What are Scalar and Structured Data Types?

### Scalar Data Type

A scalar data type stores a single value.

💻 Example:

```abap
DATA carrier_id TYPE /dmo/carrier_id.
DATA connection_id TYPE /dmo/connection_id.
```

Each variable stores only one value.

### Structured Data Type

A structured data type groups multiple fields into one structure.

💻 Example:

```abap
TYPES: BEGIN OF st_connection,
         carrier_id    TYPE /dmo/carrier_id,
         connection_id TYPE /dmo/connection_id,
       END OF st_connection.

DATA connection TYPE st_connection.
```

🔍 **Explanation:**

Instead of declaring separate variables, we group related fields into one structure.

---

## 🔹 Types of Internal Tables

ABAP provides three main types of internal tables.

### 1. Standard Table

- Stores records in insertion order.
- Supports index access.
- Allows duplicate entries.
- Key-based searches may require sequential scanning unless a suitable secondary key is used.

💻 Example:

```abap
DATA connections TYPE STANDARD TABLE OF st_connection
                 WITH NON-UNIQUE KEY carrier_id.
```

### 2. Sorted Table

- Automatically keeps records sorted by its primary key.
- Supports index access.
- Supports efficient key-based access.
- Can have a unique or non-unique key.

💻 Example:

```abap
DATA connections TYPE SORTED TABLE OF st_connection
                 WITH UNIQUE KEY carrier_id connection_id.
```

### 3. Hashed Table

- Uses a hash algorithm for key-based access.
- Does not support index access.
- Requires a unique primary key.
- Provides fast access using the complete hash key.

💻 Example:

```abap
DATA connections TYPE HASHED TABLE OF st_connection
                 WITH UNIQUE KEY carrier_id connection_id.
```

### 🔍 Comparison

| Feature | Standard | Sorted | Hashed |
|---|---|---|---|
| Index access | Yes | Yes | No |
| Sorted automatically | No | Yes | No |
| Duplicate primary key | Yes, with non-unique key | Depends on key | No |
| Key-based access | Depends on key | Efficient | Very fast with full key |

---

## 🔹 Unique and Non-Unique Keys

### Unique Key

A unique key does not allow two rows with the same combination of key values.

💻 Example:

```abap
DATA connections TYPE SORTED TABLE OF st_connection
                 WITH UNIQUE KEY carrier_id connection_id.
```

### Non-Unique Key

A non-unique key allows multiple rows with the same key values.

💻 Example:

```abap
DATA connections TYPE STANDARD TABLE OF st_connection
                 WITH NON-UNIQUE KEY carrier_id.
```

## 🔹 Primary Key and Secondary Key

- **Primary Key:** The main key defined for an internal table.
- **Secondary Key:** An additional key that can be defined to support alternative access paths.

Secondary keys can improve access performance when you frequently search using fields other than the primary key.

---

## 🔹 Local and Global Table Types

### Local Table Type

A local table type is declared inside an ABAP program or class.

💻 Example:

```abap
TYPES tt_connections TYPE STANDARD TABLE OF st_connection
                     WITH NON-UNIQUE KEY carrier_id.
```

### Global Table Type

A global table type is created in the ABAP Dictionary (DDIC).

It can be reused in multiple ABAP programs and classes.

---

# 📘 2. Working with Complex Internal Tables

## 🔹 Filling Complex Internal Tables

A complex internal table contains structured rows. To add data, we can use a work area.

### What is a Work Area?

A work area is a structure that temporarily holds one row of an internal table.

Think of it as a temporary container used to prepare a record before adding it to the internal table.

### 1. Declare a Work Area Using LIKE LINE OF

💻 Example:

```abap
DATA connection LIKE LINE OF connections.
```

🔍 **Explanation:**

`LIKE LINE OF` automatically takes the row structure of the internal table `connections`.

**Advantages:**

- Clearly identifies the variable as a work area.
- Automatically follows the internal table's row structure if it changes.

### 2. Fill a Work Area and Use APPEND

💻 Example:

```abap
connection-carrier_id      = 'SQ'.
connection-connection_id   = '0001'.
connection-airport_from_id = 'SFO'.
connection-airport_to_id   = 'SIN'.

APPEND connection TO connections.
```

🔍 **Explanation:**

1. Assign values to the work area.
2. Use `APPEND` to insert the record into the internal table.

### 3. Use VALUE #( ) to Fill a Work Area

Instead of assigning values individually, we can use the `VALUE #( )` expression.

💻 Example:

```abap
connection = VALUE #(
    carrier_id      = 'SQ'
    connection_id   = '0001'
    airport_from_id = 'SFO'
    airport_to_id   = 'SIN'
).

APPEND connection TO connections.
```

🔍 **Explanation:**

`VALUE #( )` creates a structure and assigns values to its fields.

### 4. APPEND VALUE #( ) Directly

We can also add a row without declaring a separate work area.

💻 Example:

```abap
APPEND VALUE #(
    carrier_id      = 'SQ'
    connection_id   = '0001'
    airport_from_id = 'SFO'
    airport_to_id   = 'SIN'
) TO connections.
```

🔍 **Explanation:**

This creates and inserts the row directly into the internal table.

### 5. APPEND INITIAL LINE

💻 Example:

```abap
APPEND INITIAL LINE TO connections.
```

🔍 **Explanation:**

This adds a new row containing type-specific initial values.

You can also use this when you do not need to prepare a work area first.

### 6. Fill Multiple Rows Using VALUE #( )

💻 Example:

```abap
carriers = VALUE #(
    ( carrier_id = 'AA' carrier_name = 'American Airlines' )
    ( carrier_id = 'JL' carrier_name = 'Japan Airlines' )
    ( carrier_id = 'SQ' carrier_name = 'Singapore Airlines' )
).
```

🔍 **Explanation:**

- Each pair of parentheses represents one row.
- Multiple rows can be inserted in a single assignment.
- Fields not specified receive their type-specific initial values.

⚠️ **Important:** Assigning a new `VALUE #( )` table value replaces the existing contents of the target internal table.

### 7. Copy Data Using CORRESPONDING #( )

The `CORRESPONDING` operator copies values between fields that have the same names.

💻 Example:

```abap
connections = CORRESPONDING #( carriers ).
```

🔍 **Explanation:**

Suppose the source table `carriers` contains:

| carrier_id | carrier_name | currency_code |
|---|---|---|
| AA | American Airlines | USD |
| JL | Japan Airlines | JPY |

The target table `connections` contains:

| carrier_id | carrier_name | connection_id |
|---|---|---|
| AA | American Airlines | Initial |
| JL | Japan Airlines | Initial |

- Matching fields are copied.
- Source fields without matching target fields are ignored.
- Target fields without matching source fields receive initial values.

⚠️ Existing rows in the target table are deleted before the new rows are assigned.

---

## 🔹 Accessing Complex Internal Tables

We can access internal table records using index access or key access.

### 1. Index Access

Index access means retrieving a row using its position in the internal table.

💻 Example:

```abap
connection = connections[ 1 ].
```

🔍 **Explanation:**

This retrieves the first row from the internal table.

### 2. Key Access

Key access means retrieving a row using field values instead of its position.

💻 Example:

```abap
connection = connections[
    carrier_id    = 'SQ'
    connection_id = '0001'
].
```

🔍 **Explanation:**

ABAP searches for a row where:

- `carrier_id = 'SQ'`
- `connection_id = '0001'`

**Important:** In a table expression, you can use fields other than the primary key fields.

For a standard table, if multiple rows match, the first matching row is returned.

### 3. Handling CX_SY_ITAB_LINE_NOT_FOUND

If no matching row exists, a table expression raises the exception `CX_SY_ITAB_LINE_NOT_FOUND`.

We can handle it using TRY and CATCH.

💻 Example:

```abap
TRY.

    connection = connections[
        carrier_id    = 'SQ'
        connection_id = '9999'
    ].

  CATCH CX_SY_ITAB_LINE_NOT_FOUND.

    out->write( 'Connection not found' ).

ENDTRY.
```

🔍 **Explanation:**

- `TRY` executes the table access.
- `CATCH` handles the exception if no matching row is found.
- This helps avoid an unhandled runtime error.

### 4. LOOP AT with WHERE Condition

Use `LOOP AT` to process multiple rows that satisfy a condition.

💻 Example:

```abap
LOOP AT connections INTO connection
     WHERE airport_from_id = 'SFO'.

    out->write( connection ).

ENDLOOP.
```

🔍 **Explanation:**

This loop processes only the records where the departure airport is `SFO`.

You can use conditions such as:

| Operator | Meaning |
|---|---|
| `=` | Equal to |
| `<>` | Not equal to |
| `>` | Greater than |
| `>=` | Greater than or equal to |
| `<` | Less than |
| `<=` | Less than or equal to |
| `BETWEEN` | Within a range |

You can combine conditions using `AND` and `OR`.

---

## 🔹 Modifying Complex Internal Tables

Sometimes we need to update existing records in an internal table.

ABAP provides the `MODIFY` statement.

### 1. MODIFY TABLE – Key Access

This statement identifies the row using its key fields.

💻 Example:

```abap
DATA carrier LIKE LINE OF carriers.

carrier = carriers[ carrier_id = 'JL' ].

carrier-currency_code = 'JPY'.

MODIFY TABLE carriers FROM carrier.
```

🔍 **Explanation:**

1. Retrieve the carrier with ID `JL`.
2. Change its currency code to `JPY`.
3. Use `MODIFY TABLE` to update the matching row.

⚠️ **Important:** `MODIFY TABLE` uses key access. You can update non-key fields, but you cannot change the table's key fields with this statement.

### 2. MODIFY with INDEX – Index Access

This statement updates a row using its position.

💻 Example:

```abap
carrier-carrier_id    = 'LH'.
carrier-currency_code = 'EUR'.

MODIFY carriers FROM carrier INDEX 1.
```

🔍 **Explanation:**

This replaces the first row with the values from the work area.

Unlike `MODIFY TABLE`, this form can also replace key fields.

### 3. MODIFY Inside LOOP

We can modify multiple records by using `MODIFY` inside a loop.

💻 Example:

```abap
LOOP AT carriers INTO carrier
     WHERE currency_code IS INITIAL.

    carrier-currency_code = 'USD'.

    MODIFY carriers FROM carrier.

ENDLOOP.
```

🔍 **Explanation:**

1. Loop through the carrier records.
2. Find records where `currency_code` is initial.
3. Change the currency code to `USD`.
4. Write the updated work area back into the internal table.

⚠️ **Important:** When using this short form of `MODIFY` without `INDEX`, it must be inside a `LOOP ... ENDLOOP` block. ABAP then knows which current row to update.

If you change only the work area and do not use `MODIFY`, the changes will not be saved in the internal table.

---

## 🔹 Complex Internal Tables in ABAP SQL

ABAP SQL is used to read data from database tables and CDS views.

We can store the retrieved data in structures or internal tables.

### 1. SELECT SINGLE ... INTO

Use `SELECT SINGLE` when you need one matching database record.

💻 Example:

```abap
DATA airport_full TYPE /DMO/I_Airport.

SELECT SINGLE
    FROM /DMO/I_Airport
    FIELDS AirportID, Name, City, CountryCode
    WHERE City = 'Zurich'
    INTO @airport_full.
```

🔍 **Explanation:**

- `SELECT SINGLE` reads one matching record.
- `FROM` specifies the database source.
- `FIELDS` specifies the fields to retrieve.
- `WHERE` specifies the condition.
- `INTO` stores the result in a structure.

### 2. SELECT ... INTO TABLE

Use `INTO TABLE` when you want to retrieve multiple records.

💻 Example:

```abap
DATA airports_full TYPE STANDARD TABLE OF /DMO/I_Airport
                    WITH NON-UNIQUE KEY AirportID.

SELECT
    FROM /DMO/I_Airport
    FIELDS AirportID, Name, City, CountryCode
    WHERE City = 'London'
    INTO TABLE @airports_full.
```

🔍 **Explanation:**

This retrieves all matching airport records for London and stores them in the internal table `airports_full`.

### 3. FIELDS * and INTO CORRESPONDING FIELDS OF TABLE

We can use `FIELDS *` to select all fields and `INTO CORRESPONDING FIELDS OF TABLE` to copy matching field names.

💻 Example:

```abap
SELECT
    FROM /DMO/I_Airport
    FIELDS *
    WHERE City = 'London'
    INTO CORRESPONDING FIELDS OF TABLE @airports.
```

🔍 **Explanation:**

ABAP copies only the fields whose names match between the database result and the target internal table's row structure.

### 4. Inline Declaration in SELECT

We can declare an internal table directly inside the SELECT statement using `@DATA( )`.

💻 Example:

```abap
SELECT
    FROM /DMO/I_Airport
    FIELDS AirportID, Name AS AirportName
    WHERE City = 'London'
    INTO TABLE @DATA(airports_inline).
```

🔍 **Explanation:**

- `@DATA(airports_inline)` creates the internal table automatically.
- Its row structure is derived from the fields in the SELECT statement.
- `AS AirportName` gives the selected field an alias.

⚠️ **Important:**

- Inline internal table declarations are supported after `INTO TABLE`.
- They are not supported after `INTO CORRESPONDING FIELDS OF TABLE`.
- Inline-declared internal tables are standard tables without an explicit key.
- You cannot use this inline declaration to create sorted or hashed tables.

### 5. UNION ALL

`UNION ALL` combines the results of two or more SELECT statements.

💻 Example:

```abap
SELECT FROM /DMO/I_Carrier
       FIELDS 'Airline' AS type,
              AirlineID AS Id,
              Name
       WHERE CurrencyCode = 'GBP'

UNION ALL

SELECT FROM /DMO/I_Airport
       FIELDS 'Airport' AS type,
              AirportID AS Id,
              Name
       WHERE City = 'London'

INTO TABLE @DATA(names).
```

🔍 **Explanation:**

This query combines:

- Airlines whose currency code is `GBP`.
- Airports located in London.

Both SELECT statements return compatible fields, and the database combines the results into one result table.

The `type` field helps identify whether a record represents an airline or an airport.

### UNION vs UNION ALL

| UNION | UNION ALL |
|---|---|
| Combines results | Combines results |
| Removes duplicate rows | Keeps duplicate rows |
| Performs duplicate elimination | Avoids duplicate elimination |

🔑 Use `UNION ALL` when duplicate removal is not required.

---

# 📘 3. Quick Revision

| ABAP Statement / Concept | Simple Meaning |
|---|---|
| `TYPES BEGIN OF` | Defines a structure |
| `STANDARD TABLE` | Standard internal table |
| `SORTED TABLE` | Automatically sorted internal table |
| `HASHED TABLE` | Hash-based internal table |
| `LIKE LINE OF` | Declares a work area using the table's row type |
| `APPEND` | Adds a new row |
| `APPEND INITIAL LINE` | Adds an empty row with initial values |
| `VALUE #( )` | Creates and assigns values |
| `CORRESPONDING #( )` | Copies fields with matching names |
| `table[ index ]` | Accesses a row by index |
| `table[ field = value ]` | Accesses a row by field values |
| `LOOP AT ... WHERE` | Processes rows matching a condition |
| `MODIFY TABLE` | Updates a row using key access |
| `MODIFY ... INDEX` | Updates a row using index access |
| `SELECT SINGLE` | Retrieves one matching record |
| `SELECT ... INTO TABLE` | Retrieves multiple records |
| `INTO CORRESPONDING FIELDS OF TABLE` | Copies matching fields into an internal table |
| `@DATA( )` | Declares a data object inline |
| `UNION ALL` | Combines SELECT results without removing duplicates |

---

# ⚠️ 4. Common Mistakes to Avoid

1. Forgetting to declare a structured work area for a complex internal table.
2. Using `APPEND` without filling the work area when actual values are expected.
3. Assuming `CORRESPONDING` copies fields with different names.
4. Accessing a table expression without handling `CX_SY_ITAB_LINE_NOT_FOUND` when a row may not exist.
5. Confusing `MODIFY TABLE` (key access) with `MODIFY ... INDEX` (index access).
6. Forgetting to use `MODIFY` after changing a work area inside a loop.
7. Using `MODIFY` without `INDEX` outside a loop.
8. Assuming inline-declared internal tables are sorted or hashed.
9. Confusing `UNION` with `UNION ALL`.

---

# 🔑 5. Key Takeaways

- A complex internal table contains multiple fields in each row.
- Structures define the row format of complex internal tables.
- Standard, sorted, and hashed tables have different access and key characteristics.
- A work area temporarily holds one row of an internal table.
- `APPEND` and `VALUE #( )` are useful for filling internal tables.
- `CORRESPONDING #( )` copies data between identically named fields.
- Table expressions allow access using index or field values.
- `LOOP AT ... WHERE` processes records matching specific conditions.
- `MODIFY TABLE` updates records using key access.
- `MODIFY ... INDEX` updates records using index access.
- ABAP SQL can retrieve one record into a structure or multiple records into an internal table.
- `UNION ALL` combines compatible SELECT results without removing duplicates.

---

# 🎯 6. Practice in Eclipse ADT

To understand these topics practically:

1. Create a global ABAP class implementing `IF_OO_ADT_CLASSRUN`.
2. Declare a structure for airline or flight connection data.
3. Create an internal table using that structure.
4. Insert records using `APPEND` and `VALUE #( )`.
5. Copy data using `CORRESPONDING #( )`.
6. Retrieve records using index access and key access.
7. Use `LOOP AT ... WHERE` to filter records.
8. Update records using `MODIFY TABLE` and `MODIFY ... INDEX`.
9. Read database records using `SELECT SINGLE` and `SELECT ... INTO TABLE`.
10. Experiment with `UNION ALL`.

**Useful ADT shortcuts:**

- `CTRL + F3` – Activate the class.
- `F9` – Execute the ABAP console application.

---

**📌 Final Summary:** Declaring Complex Internal Tables teaches how to define structured rows and choose an appropriate table type. Working with Complex Internal Tables teaches how to fill, access, modify, and retrieve structured data using ABAP statements and ABAP SQL.
