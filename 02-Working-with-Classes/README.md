
# SAP ABAP OOPs — Local Classes & Attributes

## 1. Local Classes vs. Global Classes

ABAP classes are classified into two types:

| Local Class | Global Class |
|---|---|
| Defined within an ABAP program or class. | Stored centrally as a repository object (class pool). |
| Used only within the program where it is defined. | Reusable across different ABAP programs and classes. |
| Suitable for program-specific functionality. | Suitable for reusable business logic. |

### Creating a Local Class in ADT

1. Open the global class in Eclipse ADT.
2. Navigate to the **Local Types** tab.
3. Type `lcl` in the editor.
4. Press `Ctrl + Space`.
5. Select the local class template.
6. Replace the template name with your class name.
7. Remove `CREATE PRIVATE` if object creation is required from outside the class.

---

## 2. Structure of a Class

An ABAP class consists of two main parts:

### A. Definition

Declares the components of the class, such as:
- Attributes
- Methods
- Constants
- Types

Syntax:

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA conn_id TYPE i.
    METHODS display.
ENDCLASS.
```

### B. Implementation

Contains the executable code of the class methods.

Syntax:

```abap
CLASS lcl_connection IMPLEMENTATION.
  METHOD display.
    " Method logic goes here
  ENDMETHOD.
ENDCLASS.
```

**Remember:**
- `DEFINITION` declares what the class contains.
- `IMPLEMENTATION` defines how its methods work.
- Implementation is required when the class has methods that need implementation.

---

## 3. Visibility Sections

Visibility sections determine where class components can be accessed.

| Visibility | Description |
|---|---|
| `PUBLIC SECTION` | Accessible from outside the class, subject to normal access rules. |
| `PROTECTED SECTION` | Accessible within the class and its subclasses. |
| `PRIVATE SECTION` | Accessible only within the class itself. |

### Order of Visibility Sections

```abap
CLASS lcl_example DEFINITION.
  PUBLIC SECTION.
    " Public components

  PROTECTED SECTION.
    " Protected components

  PRIVATE SECTION.
    " Private components
ENDCLASS.
```

**Important:** The order must be:

`PUBLIC SECTION` → `PROTECTED SECTION` → `PRIVATE SECTION`

All declarations must be placed inside a visibility section. Unneeded sections can be omitted.

---

## 4. Attributes in ABAP

Attributes are variables that store data or represent the state of a class or its objects.

ABAP has two common types of attributes.

### A. Instance Attributes — `DATA`

- Belong to individual objects.
- Each object maintains its own value.
- Declared using the `DATA` statement.

Example:

```abap
DATA conn_id TYPE i.
```

### B. Static Attributes — `CLASS-DATA`

- Belong to the class rather than an individual object.
- Shared among all instances of the class.
- Declared using the `CLASS-DATA` statement.

Example:

```abap
CLASS-DATA conn_counter TYPE i.
```

### Complete Example

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA conn_id TYPE i.
    CLASS-DATA conn_counter TYPE i.
ENDCLASS.
```

In this example:
- `conn_id` is an instance attribute.
- `conn_counter` is a static attribute shared by all instances.

---

## 5. Instance vs. Static Attributes

| Feature | Instance Attribute | Static Attribute |
|---|---|---|
| Declaration | `DATA` | `CLASS-DATA` |
| Belongs to | Individual object | Class |
| Number of values | One per object | One shared value |
| Typical use | Object-specific ID or status | Object counter or shared configuration |

### Example Use Case

Suppose an application creates multiple flight connection objects.

- Each connection has its own `conn_id`.
- The class maintains `conn_counter` to track a shared count.

This demonstrates the difference between object-specific and class-wide data.

---

## 6. Quick Revision Notes

- **Local class:** Used within its defining program.
- **Global class:** Stored centrally and can be reused.
- **Definition:** Declares class components.
- **Implementation:** Contains method logic.
- **Attribute:** Stores class or object data.
- `DATA` → Instance attribute.
- `CLASS-DATA` → Static attribute.
- `PUBLIC` → General external access.
- `PROTECTED` → Class and subclass access.
- `PRIVATE` → Access restricted to the defining class.
- In Eclipse ADT, use the **Local Types** tab to define local classes inside a global class.

---

## 7. Interview Questions

1. What is the difference between local and global classes in ABAP?
2. What is the purpose of the class definition and implementation?
3. What are visibility sections in ABAP?
4. What is the difference between `DATA` and `CLASS-DATA`?
5. What is a static attribute?
6. Can two objects have different values for the same instance attribute?
7. Which visibility section allows access from subclasses?
8. Where do you define local classes in a global class using Eclipse ADT?

---

## 8. References

- [SAP Learning — ABAP Objects and Local Classes](https://learning.sap.com/)
- [SAP ABAP Keyword Documentation](https://help.sap.com/doc/abapdocu_latest_index_htm/latest/en-US/index.htm)

---

**Learning Path:** SAP ABAP → Object-Oriented Programming → Classes → Local and Global Classes → Attributes → Visibility Sections
