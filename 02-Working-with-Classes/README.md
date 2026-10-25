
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


# SAP ABAP OOPs — Types of Attributes

In ABAP Object-Oriented Programming (OOP), attributes are data components used to store values in a class or its objects.

There are three important types of attributes:

1. Static Attributes
2. Instance Attributes
3. Constant Attributes

---

## 1. Static Attributes

- Static attributes are **class-level properties**.
- They are declared using the `CLASS-DATA` keyword.
- Only one shared value exists per class for a static attribute.
- Changes to the shared value can be seen by all objects.
- They can be accessed using the class name or an object reference, subject to visibility rules.

### Syntax

```abap
CLASS_NAME=>ATTRIBUTE.
LO_OBJ->ATTRIBUTE.
```

**Note:** `=>` is the class component selector, while `->` is the object component selector.

### Example

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    CLASS-DATA company_name TYPE string.
ENDCLASS.

lcl_employee=>company_name = 'SAP'.
```

Here, `company_name` is shared by all instances of `lcl_employee`.

---

## 2. Instance Attributes

- Instance attributes are **object-level properties**.
- They are declared using the `DATA` keyword inside a class definition.
- Each object has its own separate value.
- Changing an instance attribute in one object does not change the corresponding attribute in another object.
- They are accessed through an object reference, subject to visibility rules.

### Syntax

```abap
LO_OBJ->ATTRIBUTE.
```

### Example

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    DATA employee_id TYPE i.
ENDCLASS.

DATA lo_emp1 TYPE REF TO lcl_employee.
DATA lo_emp2 TYPE REF TO lcl_employee.

CREATE OBJECT lo_emp1.
CREATE OBJECT lo_emp2.

lo_emp1->employee_id = 101.
lo_emp2->employee_id = 102.
```

Here:
- `lo_emp1` has `employee_id = 101`.
- `lo_emp2` has `employee_id = 102`.

Each object maintains its own `employee_id` value.

---

## 3. Constant Attributes

- Constants represent **fixed values that cannot be changed after declaration**.
- They are declared using the `CONSTANTS` keyword.
- They are class-level components and can be accessed using the class name or an object reference, subject to visibility rules.
- Their values must be specified when they are declared.

### Syntax

```abap
CLASS_NAME=>CONSTANT_NAME.
```

### Example

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    CONSTANTS company_code TYPE string VALUE 'SAP'.
ENDCLASS.

DATA(lv_code) = lcl_employee=>company_code.
```

Here, `company_code` has the fixed value `'SAP'` and cannot be reassigned.

---

## 4. Comparison Table

| Feature | Static Attribute | Instance Attribute | Constant |
|---|---|---|---|
| Declaration | `CLASS-DATA` | `DATA` | `CONSTANTS` |
| Belongs to | Class | Object | Class |
| Value | Shared | Separate per object | Fixed |
| Can be modified? | Yes | Yes | No |
| Class-name access | `=>` | No | `=>` |
| Object-reference access | `->` | `->` | `->` |

*Access to all attributes also depends on their visibility and the applicable ABAP syntax rules.*

---

## 5. Quick Revision

- `CLASS-DATA` → One shared value per class.
- `DATA` → Separate value for each object.
- `CONSTANTS` → Fixed value that cannot be reassigned.
- `=>` → Access a class-level component.
- `->` → Access an object component.

### Interview Tip

**Q: What is the main difference between static and instance attributes?**

**Answer:** Static attributes belong to the class and share one value across its instances, whereas instance attributes belong to individual objects and maintain separate values.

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
