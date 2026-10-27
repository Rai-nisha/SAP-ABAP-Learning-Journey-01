# 📘 ABAP Internal Tables — Complete Learning Notes

## 📚 Table of Contents

1. [Introduction to Internal Tables](#-1-introduction-to-internal-tables)
2. [Internal Table Structure](#-2-internal-table-structure)
3. [Types of Internal Tables](#-3-types-of-internal-tables)
4. [Declaring Internal Tables](#-4-declaring-internal-tables)
5. [Adding and Reading Data](#-5-adding-and-reading-data)
6. [Modifying and Deleting Data](#-6-modifying-and-deleting-data)
7. [Sorting and Searching](#-7-sorting-and-searching)
8. [Modern ABAP Syntax](#-8-modern-abap-syntax)
9. [Internal Tables and ABAP on HANA](#-9-internal-tables-and-abap-on-hana)
10. [Performance Optimization](#-10-performance-optimization)
11. [Common Mistakes](#-11-common-mistakes)
12. [Interview Revision](#-12-interview-revision)

---

## 📘 1. Introduction to Internal Tables

🔹 **What is an Internal Table?**

An internal table is a dynamic data object that stores multiple rows of the same line type in the memory of an ABAP program.

Internal tables are commonly used to:

- Store data retrieved from database tables using Open SQL.
- Process multiple records before displaying or saving them.
- Perform calculations, filtering, sorting, and aggregation.
- Transfer data between methods, function modules, and other program components.
- Prepare data for ALV reports, file uploads, and data migration.

🔍 **Example:** An ABAP report retrieves sales orders from `VBAK`, stores them in an internal table, and displays the results.

### 💻 Basic Example

```abap
TYPES: BEGIN OF ty_employee,
         emp_id TYPE i,
         name   TYPE string,
         salary TYPE p LENGTH 8 DECIMALS 2,
       END OF ty_employee.

DATA lt_employee TYPE STANDARD TABLE OF ty_employee
                  WITH EMPTY KEY.

APPEND VALUE #( emp_id = 101
                name   = 'Amit'
                salary = '35000.00' ) TO lt_employee.

APPEND VALUE #( emp_id = 102
                name   = 'Neha'
                salary = '42000.00' ) TO lt_employee.

LOOP AT lt_employee INTO DATA(ls_employee).
  WRITE: / ls_employee-emp_id,
           ls_employee-name,
           ls_employee-salary.
ENDLOOP.
```

🔍 **Explanation**

- `TYPES`: Defines a reusable data type.
- `ty_employee`: Structure representing one employee.
- `lt_employee`: Internal table containing employee records.
- `APPEND`: Adds a row to the end of an index table.
- `VALUE #(...)`: Constructs a row using inferred type information.
- `LOOP AT`: Processes the table row by row.
- `DATA(ls_employee)`: Declares a work area inline.

---

## 📘 2. Internal Table Structure

An internal table is characterized by three important properties:

| Property | Meaning |
|---|---|
| Line type | Defines the structure or data type of each row. |
| Table category | Defines how rows are organized and accessed. |
| Table key | Defines the fields used for key-based access and uniqueness rules. |

### 🔹 Common Internal Table Components

- **Header line:** An older declaration style in which a work area is associated with the table. Avoid it in modern ABAP.
- **Work area:** A structure used to hold or process an individual row.
- **Field symbol:** An alias that can refer directly to an existing row or component.
- **Table key:** Identifies the fields used for key-based access.
- **Secondary key:** Provides an alternative access path when a different lookup pattern is needed.

### 💻 Work Area vs Field Symbol

```abap
"Work area: copies a row into a separate structure
LOOP AT lt_employee INTO DATA(ls_employee).
  WRITE: / ls_employee-name.
ENDLOOP.

"Field symbol: refers to the existing row
LOOP AT lt_employee ASSIGNING FIELD-SYMBOL(<ls_employee>).
  WRITE: / <ls_employee>-name.
ENDLOOP.
```

🔍 Use `INTO` when a separate work area is appropriate. Use `ASSIGNING` when you need direct access to a row, especially when modifying it in place.

---

## 📘 3. Types of Internal Tables

ABAP provides three primary internal table categories.

### 🔹 3.1 Standard Table

A standard table maintains an index and is suitable for sequential processing and index-based access.

```abap
DATA lt_standard TYPE STANDARD TABLE OF ty_employee
                 WITH EMPTY KEY.

APPEND VALUE #( emp_id = 101 name = 'Amit' ) TO lt_standard.

READ TABLE lt_standard INTO DATA(ls_standard)
     INDEX 1.
```

**Use when:**
- Records are primarily appended and processed sequentially.
- Index access is important.
- Duplicate rows are allowed.

Key-based reads without an appropriate key or secondary key can require a linear search.

### 🔹 3.2 Sorted Table

A sorted table automatically maintains rows in ascending order according to its primary sorted key.

```abap
DATA lt_sorted TYPE SORTED TABLE OF ty_employee
               WITH UNIQUE KEY emp_id.

INSERT VALUE #( emp_id = 102 name = 'Neha' )
  INTO TABLE lt_sorted.

INSERT VALUE #( emp_id = 101 name = 'Amit' )
  INTO TABLE lt_sorted.
```

**Use when:**
- Data must remain sorted by the primary key.
- You need efficient key lookups.
- You frequently process ranges or groups of records by key.

A unique sorted key rejects duplicate key combinations. A non-unique sorted key permits them.

### 🔹 3.3 Hashed Table

A hashed table uses a hash algorithm for key-based access and requires a unique primary key.

```abap
DATA lt_hashed TYPE HASHED TABLE OF ty_employee
               WITH UNIQUE KEY emp_id.

INSERT VALUE #( emp_id = 101 name = 'Amit' )
  INTO TABLE lt_hashed.

READ TABLE lt_hashed INTO DATA(ls_hashed)
     WITH TABLE KEY emp_id = 101.
```

**Use when:**
- Fast exact-key lookups are frequent.
- Each key must identify one row.
- Index-based access and maintained row order are not required.

A hashed table cannot be accessed using `INDEX`.

### 🔍 Comparison

| Feature | Standard | Sorted | Hashed |
|---|---|---|---|
| Primary organization | Index | Sorted key | Hash structure |
| Index access | Yes | Yes | No |
| Key uniqueness | Non-unique primary key | Unique or non-unique | Always unique |
| Typical key lookup | Linear without optimization | Logarithmic | Expected constant-time |
| Best suited for | Sequential/index processing | Sorted and range processing | Exact-key lookup |

**Rule of thumb:** Choose the table category based on the operations your program performs most frequently, not just the number of rows.

---

## 📘 4. Declaring Internal Tables

### 🔹 Using `TYPES` and `DATA`

```abap
TYPES ty_employee_tab TYPE STANDARD TABLE OF ty_employee
                      WITH EMPTY KEY.

DATA lt_employee TYPE ty_employee_tab.
```

### 🔹 Using an Existing Dictionary Type

```abap
DATA lt_material TYPE STANDARD TABLE OF mara
                 WITH EMPTY KEY.
```

### 🔹 Using Inline Declaration

```abap
SELECT FROM mara
  FIELDS matnr, mtart, matkl
  INTO TABLE @DATA(lt_material).
```

🔍 Inline declarations reduce boilerplate when the compiler can infer the data type. The example uses modern ABAP SQL syntax; confirm that the syntax is supported by your target ABAP release.

### 🔹 Empty Key vs Explicit Key

```abap
"Useful for list-like tables with no meaningful key
DATA lt_list TYPE STANDARD TABLE OF string
             WITH EMPTY KEY.

"Useful when employee ID identifies each employee
DATA lt_employee_by_id TYPE HASHED TABLE OF ty_employee
                       WITH UNIQUE KEY emp_id.
```

Use `WITH EMPTY KEY` for list-like standard tables when no meaningful primary key is needed. Define explicit keys when key-based access and uniqueness are part of the intended design.

---

## 📘 5. Adding and Reading Data

### 🔹 Adding Rows

```abap
APPEND ls_employee TO lt_employee.

INSERT ls_employee INTO TABLE lt_employee.

INSERT ls_employee INTO lt_employee INDEX 1.
```

- `APPEND`: Adds a row to the end of a standard or sorted index table where the insertion is valid.
- `INSERT ... INTO TABLE`: Inserts according to the table category and primary key.
- `INSERT ... INDEX`: Inserts at a specified index in an index table.

For sorted tables, insertion must respect the sorted order. Hashed tables do not support index insertion.

### 🔹 Reading a Row

```abap
READ TABLE lt_employee INTO DATA(ls_employee)
     WITH KEY emp_id = 101.

IF sy-subrc = 0.
  WRITE: / ls_employee-name.
ENDIF.
```

🔍 `sy-subrc = 0` means the statement succeeded. For a failed `READ TABLE`, check `sy-subrc` before using a work area that may contain old data.

### 🔹 Reading by Index

```abap
READ TABLE lt_employee INTO DATA(ls_employee)
     INDEX 1.

IF sy-subrc = 0.
  WRITE: / ls_employee-name.
ENDIF.
```

Index access works for standard and sorted tables, not hashed tables.

### 🔹 Looping Through an Internal Table

```abap
LOOP AT lt_employee INTO DATA(ls_employee).
  WRITE: / ls_employee-emp_id,
           ls_employee-name.
ENDLOOP.
```

### 🔹 Using a Field Symbol

```abap
LOOP AT lt_employee ASSIGNING FIELD-SYMBOL(<ls_employee>).
  <ls_employee>-salary = <ls_employee>-salary * '1.10'.
ENDLOOP.
```

This increases each employee's salary by 10%. Because `ASSIGNING` references the actual row, the changes are made directly to the internal table.

---

## 📘 6. Modifying and Deleting Data

### 🔹 Modify a Row

```abap
READ TABLE lt_employee INTO DATA(ls_employee)
     WITH KEY emp_id = 101.

IF sy-subrc = 0.
  ls_employee-salary = '40000.00'.

  MODIFY TABLE lt_employee FROM ls_employee.
ENDIF.
```

`MODIFY TABLE` uses the table key. The behavior and key requirements depend on the table category and declaration.

### 🔹 Delete by Key

```abap
DELETE TABLE lt_employee
  WITH TABLE KEY emp_id = 101.
```

### 🔹 Delete by Index

```abap
DELETE lt_employee INDEX 1.
```

This form requires an index table.

### 🔹 Delete Rows Using a Condition

```abap
DELETE lt_employee WHERE salary <= 0.
```

### 🔹 Clear All Rows

```abap
CLEAR lt_employee.
```

`CLEAR` resets the internal table to its initial state. `FREE lt_employee` additionally requests release of the table's allocated memory where possible.

---

## 📘 7. Sorting and Searching

### 🔹 Sort a Standard Table

```abap
SORT lt_employee BY salary DESCENDING
                    name ASCENDING.
```

Use `SORT` when a standard table must be ordered for presentation or subsequent processing.

Sorted tables already maintain their primary sort order; you cannot freely sort them using `SORT`.

### 🔹 Search Using `BINARY SEARCH`

```abap
SORT lt_employee BY emp_id.

READ TABLE lt_employee INTO DATA(ls_employee)
     WITH KEY emp_id = 101
     BINARY SEARCH.
```

⚠️ For a standard table, the table must be sorted in ascending order by the searched key sequence in a way compatible with the binary search. If the table is modified or sorted differently, the search can return incorrect results.

For frequently repeated lookups, consider a sorted or hashed table, or a suitable secondary key.

### 🔹 Check Whether a Row Exists

```abap
IF line_exists( lt_employee[ emp_id = 101 ] ).
  WRITE: / 'Employee exists'.
ENDIF.
```

🔍 `line_exists( )` returns a Boolean result and is useful when you only need to check existence rather than retrieve a row.

### 🔹 Find a Row's Index

```abap
DATA(lv_index) = line_index(
  lt_employee[ emp_id = 101 ] ).

IF lv_index > 0.
  WRITE: / |Found at index { lv_index }|.
ENDIF.
```

For index tables, a positive result identifies the row's index. For hashed tables, `line_index( )` does not provide an ordinary row index and returns `0` for a successful table expression.

---

## 📘 8. Modern ABAP Syntax

Modern ABAP syntax includes inline declarations, constructor expressions, table expressions, and expression-based processing. The exact available features depend on your ABAP platform release and language version.

### 🔹 8.1 Constructor Operator `VALUE`

```abap
DATA(lt_numbers) = VALUE string_table(
  ( `10` )
  ( `20` )
  ( `30` )
).
```

Creates and initializes an internal table in one expression.

### 🔹 8.2 Table Expressions

```abap
DATA(ls_employee) = lt_employee[ emp_id = 101 ].
```

🔍 A table expression provides direct access to a row. If the specified row does not exist, it can raise `CX_SY_ITAB_LINE_NOT_FOUND`.

Handle the possibility of a missing row when necessary:

```abap
TRY.
    DATA(ls_employee) = lt_employee[ emp_id = 101 ].
    WRITE: / ls_employee-name.

  CATCH CX_SY_ITAB_LINE_NOT_FOUND.
    WRITE: / 'Employee not found'.
ENDTRY.
```

### 🔹 8.3 `VALUE` with `FOR`

```abap
DATA(lt_names) = VALUE string_table(
  FOR ls_employee IN lt_employee
  ( ls_employee-name )
).
```

Builds a new table containing employee names from the original table.

### 🔹 8.4 `FILTER`

```abap
DATA lt_selected TYPE SORTED TABLE OF ty_employee
                 WITH UNIQUE KEY emp_id.

lt_selected = FILTER #( lt_sorted
                        WHERE emp_id >= 100 ).
```

`FILTER` is useful for creating a subset of an internal table, but it has key and operand requirements. Verify that the source table and filter condition satisfy those requirements in your ABAP release.

### 🔹 8.5 `REDUCE`

```abap
DATA(lv_total_salary) = REDUCE decfloat34(
  INIT total = CONV decfloat34( 0 )
  FOR ls_employee IN lt_employee
  NEXT total = total + ls_employee-salary
).
```

Calculates the total salary by iterating over the table in an expression.

### 🔹 8.6 `CORRESPONDING`

```abap
lt_employee = CORRESPONDING #( lt_source ).
```

Copies compatible components between structures or internal tables. Ensure that the source and target row types and any required mapping rules are compatible.

### 🔑 Important Modern Features

| Feature | Purpose |
|---|---|
| `DATA(...)` | Inline declaration |
| `VALUE #( ... )` | Construct values and tables |
| `itab[ ... ]` | Read a row using a table expression |
| `line_exists( )` | Check row existence |
| `line_index( )` | Obtain an index where applicable |
| `FOR` | Iterate inside a constructor expression |
| `FILTER` | Select rows from a compatible internal table |
| `REDUCE` | Aggregate values using an expression |
| `CORRESPONDING` | Map compatible components |

---

## 📘 9. Internal Tables and ABAP on HANA

🔹 **What changes with SAP HANA?**

SAP HANA is an in-memory database, but an ABAP internal table is still an application-server memory object. They serve different purposes.

- Database tables store persistent business data.
- ABAP SQL retrieves or modifies database data.
- Internal tables hold data temporarily for application processing.
- SAP HANA can execute suitable filtering, joins, aggregations, and calculations at database level.

### 🔹 9.1 Use Code-to-Data Principles

Prefer performing suitable filtering and aggregation in the database instead of transferring large amounts of unnecessary data to ABAP.

**Less efficient pattern**

```abap
SELECT FROM sflight
  FIELDS carrid, connid, price
  INTO TABLE @DATA(lt_flights).

DELETE lt_flights WHERE price <= 0.
```

This retrieves rows before filtering them in ABAP.

**Preferred pattern**

```abap
SELECT FROM sflight
  FIELDS carrid, connid, price
  WHERE price > 0
  INTO TABLE @DATA(lt_flights).
```

The second version pushes the filter into the database query.

### 🔹 9.2 Select Only Required Columns

```abap
SELECT FROM mara
  FIELDS matnr, mtart, matkl
  WHERE mtart = 'FERT'
  INTO TABLE @DATA(lt_materials).
```

🔍 Avoid `SELECT *` when the program only needs a few fields. Reducing transferred columns can lower data-transfer and memory costs.

### 🔹 9.3 Aggregate at Database Level

```abap
SELECT FROM sflight
  FIELDS carrid,
         COUNT( * ) AS flight_count,
         SUM( seatsocc ) AS occupied_seats
  GROUP BY carrid
  INTO TABLE @DATA(lt_summary).
```

This example lets the database perform grouping and aggregation before returning the results.

### 🔹 9.4 Use Internal Tables for Application Processing

```abap
SELECT FROM sflight
  FIELDS carrid, connid, price
  WHERE carrid = 'LH'
  INTO TABLE @DATA(lt_flights).

SORT lt_flights BY price DESCENDING.

LOOP AT lt_flights INTO DATA(ls_flight).
  WRITE: / ls_flight-carrid,
           ls_flight-connid,
           ls_flight-price.
ENDLOOP.
```

This example is appropriate when ABAP needs to process or display the retrieved result set.

### 🔹 9.5 Internal Tables as SQL Data Sources

On supported ABAP releases, an internal table can be used as a data source in ABAP SQL, enabling database-style operations over in-memory application data.

```abap
SELECT FROM @lt_flights AS flight
  FIELDS flight~carrid,
         COUNT( * ) AS flight_count
  GROUP BY flight~carrid
  INTO TABLE @DATA(lt_flight_counts).
```

⚠️ **Release note:** The availability and restrictions of internal tables in the `FROM` clause depend on the ABAP release, database, and language version. This feature does not mean every internal-table operation runs inside SAP HANA; ABAP SQL may process internal-table sources through its in-memory SQL engine.

### 🔑 ABAP on HANA Best Practices

- Filter records as early as possible using ABAP SQL.
- Retrieve only the columns the application needs.
- Use database aggregation for suitable large-data calculations.
- Avoid unnecessary transfers from the database to the application server.
- Choose internal table categories according to access patterns.
- Measure performance rather than assuming a particular syntax is always faster.
- Consider CDS views and other database-level modeling where appropriate.

---

## 📘 10. Performance Optimization

### 🔹 Choose the Correct Table Type

- Standard table: sequential or index-heavy processing.
- Sorted table: sorted access, key lookups, and range processing.
- Hashed table: frequent exact-key lookups.

### 🔹 Avoid Nested Loops Where Possible

**Potentially expensive approach**

```abap
LOOP AT lt_employee INTO DATA(ls_employee).
  LOOP AT lt_department INTO DATA(ls_department).
    IF ls_employee-emp_id = ls_department-emp_id.
      "Process matching records
    ENDIF.
  ENDLOOP.
ENDLOOP.
```

This may perform many comparisons as the datasets grow.

**Alternative:** Use a suitable hashed or sorted lookup table, or perform a suitable join in ABAP SQL when the data is available in database tables.

### 🔹 Consider Secondary Keys

```abap
TYPES ty_employee_tab TYPE STANDARD TABLE OF ty_employee
  WITH EMPTY KEY
  WITH UNIQUE HASHED KEY by_emp_id COMPONENTS emp_id.

DATA lt_employee TYPE ty_employee_tab.
```

Read using the named secondary key:

```abap
READ TABLE lt_employee INTO DATA(ls_employee)
  WITH TABLE KEY by_emp_id COMPONENTS emp_id = 101.
```

Secondary keys can improve repeated lookups but consume extra memory and add maintenance overhead. They are most useful when their access benefits outweigh those costs.

### 🔹 Avoid Unnecessary Copies

```abap
LOOP AT lt_employee ASSIGNING FIELD-SYMBOL(<ls_employee>).
  <ls_employee>-salary = <ls_employee>-salary + 1000.
ENDLOOP.
```

Use field symbols when direct row access is useful, particularly when modifying large structured rows. Avoid unnecessary copying of entire tables when a reference or targeted operation will suffice.

### 🔹 Measure Performance

Use suitable tools available in your system, such as:

- **SAT** — ABAP runtime analysis.
- **ST05** — SQL trace.
- **SQL Monitor (SQLM)** — SQL workload monitoring.
- **ATC** — ABAP Test Cockpit for static checks and quality findings.

---

## 📘 11. Common Mistakes

| Mistake | Better practice |
|---|---|
| Using a standard table for every scenario | Choose the table category based on access patterns. |
| Using `BINARY SEARCH` without sorting correctly | Sort using a compatible key sequence first. |
| Accessing a hashed table by index | Use key-based access. |
| Using table expressions without handling missing rows | Use `line_exists( )` or exception handling where appropriate. |
| Using `SELECT *` unnecessarily | Select only the required fields. |
| Loading a huge dataset before filtering | Push suitable filters and aggregations to the database. |
| Adding many secondary keys without measurement | Account for memory and maintenance costs. |
| Modifying a sorted table's key fields carelessly | Follow the table's key and uniqueness rules. |
| Assuming HANA makes all ABAP code automatically fast | Analyze database and application-server workloads separately. |
| Using obsolete header-line declarations | Prefer explicit table types and work areas. |

---

## 📘 12. Interview Revision

### 🔹 Frequently Asked Questions

**1. What is an internal table?**

A dynamic ABAP data object that stores multiple rows of a common line type in program memory.

**2. What are the three primary internal table types?**

Standard, sorted, and hashed tables.

**3. What is the difference between a standard and sorted table?**

A standard table primarily supports index-based and sequential processing, while a sorted table automatically maintains its rows according to its sorted primary key.

**4. Why use a hashed table?**

For frequent exact-key lookups where a unique key is suitable.

**5. Can a hashed table contain duplicate primary key values?**

No. Its primary hash key is always unique.

**6. What is the difference between `APPEND` and `INSERT`?**

`APPEND` adds a row at the end of an index table. `INSERT ... INTO TABLE` inserts according to the table category and primary key rules.

**7. What is `BINARY SEARCH`?**

A search technique for a correctly sorted standard table that reduces lookup work compared with a linear search.

**8. What is a table expression?**

An expression such as `itab[ key = value ]` that accesses a table row and can raise an exception if no matching row exists.

**9. What is a secondary key?**

An additional named key that enables another efficient access path for an internal table.

**10. How do internal tables relate to SAP HANA?**

Internal tables store temporary application data, while SAP HANA stores and processes persistent database data. Good ABAP design avoids unnecessary data transfer and uses the database for suitable operations.

**11. How can you improve internal table performance?**

Select a suitable table type, avoid repeated linear searches, minimize unnecessary copies, consider secondary keys carefully, and measure the program's runtime.

**12. What is the difference between `INTO` and `ASSIGNING` in a loop?**

`INTO` copies each row into a work area. `ASSIGNING` makes a field symbol refer directly to the existing table row.

---

## 🔑 Key Takeaways

- Understand line types, table categories, and table keys before choosing a declaration.
- Use standard tables for sequential/index-oriented work, sorted tables for ordered/key-based processing, and hashed tables for exact-key access.
- Use modern ABAP expressions where supported and appropriate.
- Prefer database-side filtering and aggregation for suitable workloads on SAP HANA.
- Treat performance recommendations as design guidance, then verify with runtime and SQL analysis.
- Check the target ABAP release before adopting newer syntax or features.

## 📚 Official SAP References

- [Creating Internal Tables — SAP Help Portal](https://help.sap.com/docs/abap-cloud/abap-concepts/how-to-create-internal-tables-locally)
- [Distinguishing Table Keys in Internal Tables — SAP Help Portal](https://help.sap.com/docs/abap-cloud/abap-concepts/distinguishing-table-keys-in-internal-tables)
- [Secondary Keys — SAP Help Portal](https://help.sap.com/docs/abap-cloud/abap-keywords/types-secondary-key)
- [ABAP SQL Overview — SAP Help Portal](https://help.sap.com/docs/abap-cloud/abap-keywords/abap-sql-overview)
- [Internal Tables in ABAP Release 7.40 SP02](https://help.sap.com/doc/abapdocu_752_index_htm/7.52/en-US/abennews-740-itab.htm)

---

*Learning note: Examples are intended for practice and may require adaptation to the syntax level and language version of your SAP system. Validate them in your target ABAP environment before using them in production.*
