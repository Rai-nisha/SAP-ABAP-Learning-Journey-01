# 📘 SAP ABAP OOPs — Local Classes & Attributes

## 📚 Table of Contents

1. [Local Classes vs. Global Classes](#-1-local-classes-vs-global-classes)
2. [Structure of a Class](#-2-structure-of-a-class)
3. [Creating Instances of a Class](#-3-creating-instances-of-a-class)
4. [Visibility Sections](#-4-visibility-sections)
5. [Attributes in ABAP](#-5-attributes-in-abap)
   - [Static Attributes](#-a-static-attributes)
   - [Instance Attributes](#-b-instance-attributes)
   - [Constant Attributes](#-c-constant-attributes)
   - [Comparison Table](#-comparison-table)
6. [Defining and Calling Methods](#6-defining-and-calling-methods)
7. [Exception Handling](#-7-exception-handling)
8. [Using Encapsulation to Ensure Consistency](#-8-using-encapsulation-to-ensure-consistency)
9. [Using Constructors in ABAP](#-9-using-constructors-in-abap)
10. [References](#-references)
11. [Learning Path](#-learning-path)

---

## 📘 1. Local Classes vs. Global Classes

ABAP classes are classified into two types:

| Local Class | Global Class |
|---|---|
| Defined within an ABAP program or class. | Stored centrally as a repository object (class pool). |
| Used only within the program where it is defined. | Reusable across different ABAP programs and classes. |
| Suitable for program-specific functionality. | Suitable for reusable business logic. |

### 🔹 Creating a Local Class in ADT

1. Open the global class in Eclipse ADT.
2. Navigate to the **Local Types** tab.
3. Type `lcl` in the editor.
4. Press `Ctrl + Space`.
5. Select the local class template.
6. Replace the template name with your class name.
7. Remove `CREATE PRIVATE` if object creation is required from outside the class.

---

## 📘 2. Structure of a Class

An ABAP class consists of two main parts:

### 🔹 A. Definition

Declares the components of the class, such as:

- Attributes
- Methods
- Constants
- Types

**💻 Syntax**

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA conn_id TYPE i.
    METHODS display.
ENDCLASS.
```

### 🔹 B. Implementation

Contains the executable code of the class methods.

**💻 Syntax**

```abap
CLASS lcl_connection IMPLEMENTATION.
  METHOD display.
    " Method logic goes here
  ENDMETHOD.
ENDCLASS.
```

**🔑 Remember**

- `DEFINITION` declares what the class contains.
- `IMPLEMENTATION` defines how its methods work.
- Implementation is required when the class has methods that need implementation.

---

## 📘 3. Creating Instances of a Class

### 🔹 What Is an Instance?

An **instance** is an object created from a class. A class acts as a blueprint, while an object is an instance of that blueprint.

### 🔹 Steps to Create an Instance

1. Declare an object reference using `TYPE REF TO`.
2. Create an object using `CREATE OBJECT` or `NEW`.
3. Access attributes and methods using the `->` operator.

### 💻 Example Using `CREATE OBJECT`

```abap
DATA lo_employee TYPE REF TO lcl_employee.

CREATE OBJECT lo_employee.
```

**🔍 Explanation**

- `TYPE REF TO` declares an object reference.
- `CREATE OBJECT` creates an instance of the class.
- `lo_employee` holds the reference to the created object.

### 💻 Example Using `NEW`

```abap
DATA(lo_employee) = NEW lcl_employee( ).
```

The `NEW` operator creates an instance and returns its reference.

### 🔹 Accessing Attributes and Methods

```abap
lo_employee->employee_id = 101.
lo_employee->display( ).
```

- `->` accesses instance attributes and methods.
- Each object has its own instance attributes.

---

### 🔹 Understanding Object References and the `NEW` Operator

A reference variable is used to point to an object in memory. It does not contain the object's data directly; it holds a reference that allows the program to access the object.

#### 1. Declaring a Reference Variable

**💻 Code**

```abap
DATA lo_employee TYPE REF TO lcl_employee.
```

**🔍 Explanation**

- `DATA` declares a variable.
- `lo_employee` is the reference variable.
- `TYPE REF TO lcl_employee` means the variable can refer to an instance of the `lcl_employee` class.
- Initially, the reference is `INITIAL` (a null reference), meaning it does not point to an object.

#### 2. Creating an Object Using `NEW`

**💻 Code**

```abap
lo_employee = NEW lcl_employee( ).
```

**🔍 Explanation**

- `NEW` creates an instance of `lcl_employee`.
- The expression returns a reference to the newly created object.
- The reference is assigned to `lo_employee`.

**🔹 Using `#` for Type Inference**

```abap
DATA lo_employee TYPE REF TO lcl_employee.

lo_employee = NEW #( ).
```

The `#` tells ABAP to infer the class type from the expected type of the expression. Here, ABAP knows that `lo_employee` refers to `lcl_employee`.

#### 3. Inline Declaration with `NEW`

**💻 Code**

```abap
DATA(lo_employee) = NEW lcl_employee( ).
```

This combines declaring the reference variable and creating the object in one statement.

ABAP infers the type of `lo_employee` as `REF TO lcl_employee`.

#### 4. Comparing the Two Approaches

| Feature | Inline Declaration | Explicit Declaration |
|---|---|---|
| Code | `DATA(lo_employee) = NEW lcl_employee( ).` | `DATA lo_employee TYPE REF TO lcl_employee.` |
| Object creation | In the same statement | In a separate statement |
| Type declaration | Inferred automatically | Declared explicitly |
| Best suited for | Short, concise code | When the reference is needed before object creation |

Both approaches are valid. You can also use `CREATE OBJECT` to create an object after declaring its reference variable.

> ⚠️ **Important:** The object must exist before you access its components. Accessing an instance through an initial (null) reference can cause a runtime error.

#### 🔑 Key Points

- `TYPE REF TO` declares an object reference.
- `NEW lcl_employee( )` creates an object and returns its reference.
- `NEW #( )` infers the class type from the expected type.
- `DATA(lo_employee) = NEW lcl_employee( ).` declares the reference and creates the object in one step.
- `->` accesses instance components.
- `=>` accesses static components.

---

## 📘 4. Visibility Sections

Visibility sections determine where class components can be accessed.

| Visibility | Description |
|---|---|
| `PUBLIC SECTION` | Accessible from outside the class, subject to normal access rules. |
| `PROTECTED SECTION` | Accessible within the class and its subclasses. |
| `PRIVATE SECTION` | Accessible only within the class itself. |

### 🔹 Order of Visibility Sections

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

**🔑 Important**

The order must be:

`PUBLIC SECTION` → `PROTECTED SECTION` → `PRIVATE SECTION`

All declarations must be placed inside a visibility section. Unneeded sections can be omitted.

---

## 📘 5. Attributes in ABAP

Attributes are variables that store data or represent the state of a class or its objects.

There are three important types of attributes:
🔹 Static Attributes
🔹 Instance Attributes
🔹 Constant Attributes

---

### 🔹 A. Static Attributes

- Static is the **class level property**.
- Static Attributes can be accessed from the class name as well the object names.
  - `CLASS_NAME=>ATTR`
  - `LO_OBJ->ATTR`
- For the static attributes there is only one memory is allocated and it is shared among all the other objects, so if any changes will be made by anyone, then it will reflect to other objects.
- Static Attributes are declared using the **`CLASS-DATA`** keyword.
-  Every instance of the class—and any subclasses—shares the exact same static attribute. Updating the value in one object immediately reflects across all other objects and the class itself

#### 💻 Example

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    CLASS-DATA company_name TYPE string.
ENDCLASS.

lcl_employee=>company_name = 'SAP'.
```

🔍 Here, `company_name` is shared by all instances of `lcl_employee`.

---

### 🔹 B. Instance Attributes

- Instance is the object level property.
- Instance attributes can be accessed by the object names only.
  - `LO_OBJ->ATTR`
- They are declared using **`DATA`** keyword.
- For everyone object different memory is allocated for these attributes.

#### 💻 Syntax

```abap
LO_OBJ->ATTRIBUTE.
```

#### 💻 Example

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

**🔍 Explanation**

- `lo_emp1` has `employee_id = 101`.
- `lo_emp2` has `employee_id = 102`.

Each object maintains its own `employee_id` value.

---

### 🔹 C. Constant Attributes

- Constants represent **fixed values that cannot be changed after declaration**.
- They are declared using the `CONSTANTS` keyword.
- They are class-level components and can be accessed using the class name or an object reference, subject to visibility rules.
- Their values must be specified when they are declared.

#### 💻 Syntax

```abap
CLASS_NAME=>CONSTANT_NAME.
```

#### 💻 Example

```abap
CLASS lcl_employee DEFINITION.
  PUBLIC SECTION.
    CONSTANTS company_code TYPE string VALUE 'SAP'.
ENDCLASS.

DATA(lv_code) = lcl_employee=>company_code.
```

🔍 Here, `company_code` has the fixed value `'SAP'` and cannot be reassigned.

---

### 🔹 Comparison Table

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

## 6. Defining and Calling Methods

### 📘 Method Definition

🔍 A **method** is a block of code inside a class that performs a specific task.

- `METHODS` defines an instance method.
- `CLASS-METHODS` defines a static method.
- Every defined method must have an implementation.
- The signature of a method consists of parameters and exceptions. Each parameter has a name and a type.

### 🔹 Types of Method Parameters

| Parameter | Purpose |
|---|---|
| `IMPORTING` | Receives input; read-only inside the method. |
| `EXPORTING` | Returns output values to the caller. |
| `CHANGING` | Receives, modifies, and returns values. |
| `RETURNING` | Returns a single result usable in an expression. |

🔍 `IMPORTING` and `CHANGING` parameters are mandatory by default. Use `OPTIONAL` or `DEFAULT` to make them optional. A method can have only one `RETURNING` parameter, declared using `VALUE(...)`.

### 💻 Example: Defining a Method

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA carrier_id TYPE string.

    METHODS set_attributes
      IMPORTING
        i_carrier_id TYPE string.
ENDCLASS.
```

### 📘 Method Implementation

🔍 The implementation contains the statements executed when the method is called.

```abap
CLASS lcl_connection IMPLEMENTATION.
  METHOD set_attributes.
    carrier_id = i_carrier_id.
  ENDMETHOD.
ENDCLASS.
```

- `METHOD` starts the implementation.
- `ENDMETHOD` ends the implementation.


## 📘 Using `ME` to Access Instance Attributes

### 🔹 What is `ME`?

🔍 `ME` is a built-in reference variable available in instance methods. It refers to the **current object**.

- `ME->attribute` accesses an attribute of the current object.
- Using `ME` is optional unless needed to resolve naming conflicts.
- It helps distinguish class attributes from parameters with the same name.

### 💻 Example

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    DATA carrier_id TYPE string.

    METHODS set_attributes
      IMPORTING carrier_id TYPE string.
ENDCLASS.

CLASS lcl_connection IMPLEMENTATION.
  METHOD set_attributes.
    me->carrier_id = carrier_id.
  ENDMETHOD.
ENDCLASS.
```

### 🔍 Explanation

In `me->carrier_id = carrier_id`:

- `me->carrier_id` refers to the object's attribute.
- `carrier_id` refers to the importing parameter.
- The parameter's value is assigned to the object's attribute.

### 🔑 Key Takeaway

**`ME` refers to the current object and helps distinguish instance attributes from parameters or local variables with the same name.**


### 📘 Calling Methods

- Instance methods use `->`.
- Static methods use `=>`.

```abap
DATA(connection) = NEW lcl_connection( ).

connection->set_attributes(
  i_carrier_id = 'LH'
).
```

🔍 The object reference `connection` calls `set_attributes`, which assigns the carrier ID.

### 📘 Functional Methods

🔍 A **functional method** has a `RETURNING` parameter and returns a result that can be used directly in an expression.

```abap
METHODS get_carrier
  RETURNING VALUE(r_carrier) TYPE string.
```

💻 **Calling the Method**

```abap
DATA(result) = connection->get_carrier( ).
```

⚠️ A method can have only one `RETURNING` parameter.

---

## 📘 7. Exception Handling

🔍 **Exception handling in ABAP allows a method to report an error and gives the calling program a chance to handle it instead of terminating the program.**

### 🔹 1. What Does `RAISE EXCEPTION TYPE` Mean?

When an error occurs inside a method, you can raise an exception using:

```abap
RAISE EXCEPTION TYPE cx_abap_invalid_value.
```

Here:
- `RAISE EXCEPTION TYPE` raises an exception.
- `cx_abap_invalid_value` is an exception class.
- ABAP creates an exception object from that class.
- The method stops executing at that point.

### 🔹 2. Simple Example

Suppose a method checks whether a carrier ID is empty. If it is empty, the method raises an exception.

💻 **Example:**

```abap
CLASS lcl_connection DEFINITION.
  PUBLIC SECTION.
    METHODS set_carrier
      IMPORTING i_carrier TYPE string
      RAISING cx_abap_invalid_value.
ENDCLASS.

CLASS lcl_connection IMPLEMENTATION.
  METHOD set_carrier.
    IF i_carrier IS INITIAL.
      RAISE EXCEPTION TYPE cx_abap_invalid_value.
    ENDIF.

    "Executed only if no exception is raised
  ENDMETHOD.
ENDCLASS.
```

🔍 Notice the `RAISING` clause in the method definition. It declares that the method can raise this exception.

### 🔹 3. How Does `TRY ... CATCH` Handle It?

The calling program can handle the exception like this:

💻 **Example:**

```abap
DATA(connection) = NEW lcl_connection( ).

TRY.
    connection->set_carrier(
      i_carrier = ``
    ).

  CATCH cx_abap_invalid_value.
    out->write( `Carrier ID cannot be empty.` ).
ENDTRY.
```

🔍 **What happens?**

1. **Call the method:** `set_carrier( )` receives an empty value.
2. **Raise an exception:** `RAISE EXCEPTION TYPE` stops the method.
3. **Find a matching `CATCH`:** The caller handles the error and displays a message.

### 🔹 4. Three Prerequisites for Handling an Exception

According to the rules in your learning material, the following conditions must be met for the exception to be handled and the program to continue normally:

| Requirement | Meaning |
|---|---|
| `RAISING` | The method signature declares the exception. |
| `TRY ... ENDTRY` | The method call is inside a `TRY` block. |
| `CATCH` | A matching handler catches the exception. |

If the exception is not handled, the program may terminate with a runtime error.

### 🔑 Key Takeaway

- `RAISE EXCEPTION TYPE` raises an error condition.
- `RAISING` declares an exception in the method signature.
- `TRY` contains code that might raise an exception.
- `CATCH` handles the exception.
- Once an exception is raised, the current method stops executing, and control passes to an appropriate exception handler.

**Remember:** `RAISE` raises the exception, `RAISING` declares it, and `CATCH` handles it.

---


## 📘 8. Using Encapsulation to Ensure Consistency

### 📘 1. What is Encapsulation?

Encapsulation means protecting the data of a class by restricting direct access to its attributes and allowing access through methods.

In simple words:

- Attributes store the object's data.
- Methods control how that data can be accessed or modified.
- The class decides whether the new values are valid or not.

### 🔹 Real-Life Example

Think about a bank account.

- Account Balance = ₹10,000
- Withdrawal Amount = ₹15,000

Should the bank allow this withdrawal?

No! The bank checks whether sufficient balance is available before allowing the withdrawal.

You cannot directly change your account balance. You must use the withdrawal process provided by the bank.

This is **Encapsulation**.

### 🔹 Without Encapsulation

```abap
balance = -5000.
```

The balance can be changed directly, potentially resulting in an invalid value.

### 🔹 With Encapsulation

```abap
withdraw( 15000 ).
```

The method checks whether sufficient balance is available before allowing the withdrawal.

---

### 📘 2. Understanding Encapsulation in SAP ABAP

Let's take the example from the SAP course.

We have a class called `lcl_connection`.

It contains two attributes:

| Attribute | Description | Example |
|---|---|---|
| `carrier_id` | Airline ID | LH |
| `connection_id` | Flight connection number | 0400 |

These two values represent a flight connection.

Now imagine someone changes the values directly:

```abap
connection->carrier_id = 'XX'.
connection->connection_id = '9999'.
```

The problem is that this combination might not represent a valid flight connection.

To prevent this, we use encapsulation.

### 🔹 Step 1: Make Attributes PRIVATE

```abap
CLASS lcl_connection DEFINITION.

  PRIVATE SECTION.

    DATA:
      carrier_id    TYPE /dmo/carrier_id,
      connection_id TYPE /dmo/connection_id.

ENDCLASS.
```

🔍 **Explanation**

- `PRIVATE` restricts direct access to attributes from outside the class.
- Only methods belonging to the class can access these attributes directly.
- External programs cannot directly read or modify them.

### 🔹 Step 2: Create a PUBLIC Method

```abap
CLASS lcl_connection DEFINITION.

  PUBLIC SECTION.

    METHODS set_attributes
      IMPORTING
        iv_carrier_id    TYPE /dmo/carrier_id
        iv_connection_id TYPE /dmo/connection_id.

  PRIVATE SECTION.

    DATA:
      carrier_id    TYPE /dmo/carrier_id,
      connection_id TYPE /dmo/connection_id.

ENDCLASS.
```

🔍 **Explanation**

- `set_attributes` is PUBLIC.
- `carrier_id` is PRIVATE.
- `connection_id` is PRIVATE.

The external program can call the method but cannot directly modify the attributes.

### 🔹 Step 3: Implement the Method

```abap
CLASS lcl_connection IMPLEMENTATION.

  METHOD set_attributes.

    carrier_id    = iv_carrier_id.
    connection_id = iv_connection_id.

  ENDMETHOD.

ENDCLASS.
```

🔍 **Explanation**

The method receives values through IMPORTING parameters and assigns them to the private attributes.

The class now controls how its attributes are updated.

⚠️ **Note:** In a real application, validation logic should be added before assigning values to ensure that the flight connection is valid.

---

### 📘 3. Two Ways to Restrict Attribute Access

SAP ABAP provides two approaches to restrict access to attributes.

### 🔹 Option 1: READ-ONLY

You can keep an attribute in the PUBLIC SECTION and add `READ-ONLY`.

```abap
CLASS lcl_connection DEFINITION.

  PUBLIC SECTION.

    DATA carrier_id TYPE /dmo/carrier_id READ-ONLY.

ENDCLASS.
```

🔍 **Explanation**

| Operation | Allowed? |
|---|---|
| Read attribute outside the class | Yes |
| Modify attribute outside the class | No |
| Modify attribute inside the class | Yes |

**Simple Meaning:** Everyone can see the value, but only the class can change it.

⚠️ **Important:** Addition `READ-ONLY` is allowed only in the PUBLIC SECTION.

### 🔹 Option 2: PRIVATE

Move the attribute into the PRIVATE SECTION.

```abap
CLASS lcl_connection DEFINITION.

  PRIVATE SECTION.

    DATA carrier_id TYPE /dmo/carrier_id.

ENDCLASS.
```

🔍 **Explanation**

| Operation | Allowed? |
|---|---|
| Read attribute outside the class | No |
| Modify attribute outside the class | No |
| Read attribute inside the class | Yes |
| Modify attribute inside the class | Yes |

**Simple Meaning:** Nobody outside the class can directly access the attribute.

---

### 📘 4. PUBLIC vs PROTECTED vs PRIVATE

These are called visibility sections in ABAP.

| Visibility | Meaning |
|---|---|
| `PUBLIC` | Accessible from outside and inside the class. |
| `PROTECTED` | Accessible inside the class and its subclasses. |
| `PRIVATE` | Accessible only inside the same class. |

### 🔹 Visibility Overview

```abap
CLASS lcl_example DEFINITION.

  PUBLIC SECTION.
    " Accessible from outside and inside the class

  PROTECTED SECTION.
    " Accessible inside the class and its subclasses

  PRIVATE SECTION.
    " Accessible only inside the same class

ENDCLASS.
```

---

### 📘 5. Important Interview Question

### 🔹 Q. Why is Encapsulation Important in OOP?

**Answer:**

Encapsulation protects the internal data of a class by restricting direct access to its attributes. It allows data modification through methods, where validation can be performed. This maintains data consistency and prevents invalid changes.

### 🔹 Q. What is the Difference Between PRIVATE and READ-ONLY?

**Answer:**

`PRIVATE` prevents external programs from directly reading or modifying an attribute.

`READ-ONLY` allows external programs to read the attribute but prevents them from modifying it.

---

### 🔑 Key Takeaways

- Encapsulation means protecting data and controlling access.
- Attributes store data, while methods control how data is accessed or modified.
- `PRIVATE` prevents direct external access.
- `READ-ONLY` allows external reading but prevents external modification.
- Public methods can be used to modify private attributes.
- Validation inside methods helps maintain data consistency.
- Encapsulation is one of the fundamental principles of Object-Oriented Programming.

---

### 🔍 Quick Revision

**Encapsulation = Private Data + Public Methods + Data Validation**

Use encapsulation to ensure that an object's data remains consistent and valid throughout its lifecycle.

---


## 📘 9. Using Constructors in ABAP

A constructor is a special method that the ABAP runtime system calls automatically to initialize an object or a class.

There are two types of constructors in ABAP:

1. **Instance Constructor** – Initializes every new object.
2. **Static Constructor (Class Constructor)** – Initializes the class only once.

---

### 📘 1. Instance Constructor

#### 🔹 Why Do We Need an Instance Constructor?

Let's continue with the example of `lcl_connection`.

Suppose our class has two attributes:

- `carrier_id`
- `connection_id`

We created a method called `set_attributes( )` to assign values.

However, there are two problems.

### 🔹 Problem 1: Object Can Be Created Without Values

```abap
DATA(connection) = NEW lcl_connection( ).
```

The object is created, but both attributes may contain initial values.

### 🔹 Problem 2: Attributes Can Be Changed Multiple Times

```abap
connection->set_attributes(
  iv_carrier_id    = 'LH'
  iv_connection_id = '0400'
).

connection->set_attributes(
  iv_carrier_id    = 'AA'
  iv_connection_id = '0017'
).
```

The same object's values can be changed repeatedly.

**Solution:** Use an instance constructor to initialize the object during creation.

### 🔹 What Is an Instance Constructor?

An instance constructor is a special method named `CONSTRUCTOR`.

It is automatically executed whenever a new object (instance) is created.

### 🔹 How an Instance Constructor Works

```text
NEW lcl_connection( )
          |
          v
    CONSTRUCTOR( )
          |
          v
  Initialize Attributes
          |
          v
      Object Ready
```

### 🔹 Step 1: Class Definition

```abap
CLASS lcl_connection DEFINITION.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_carrier_id    TYPE /dmo/carrier_id
        iv_connection_id TYPE /dmo/connection_id.

  PRIVATE SECTION.

    DATA:
      carrier_id    TYPE /dmo/carrier_id,
      connection_id TYPE /dmo/connection_id.

ENDCLASS.
```

🔍 **Explanation**

- `CONSTRUCTOR` is the reserved name for an instance constructor.
- `IMPORTING` receives values when an object is created.
- Attributes are PRIVATE, so external programs cannot directly modify them.

### 🔹 Step 2: Class Implementation

```abap
CLASS lcl_connection IMPLEMENTATION.

  METHOD constructor.

    carrier_id    = iv_carrier_id.
    connection_id = iv_connection_id.

  ENDMETHOD.

ENDCLASS.
```

🔍 **Explanation**

The constructor receives values and assigns them to the private attributes.

### 🔹 Step 3: Create an Object

```abap
DATA(connection) = NEW lcl_connection(
  iv_carrier_id    = 'LH'
  iv_connection_id = '0400'
).
```

The constructor is called automatically when the object is created.

You do not call `constructor( )` explicitly.

---

### 🔹 Step 4: Add Validation to the Constructor

What if someone tries to create an object with empty values?

```abap
DATA(connection) = NEW lcl_connection(
  iv_carrier_id    = ''
  iv_connection_id = ''
).
```

We should reject this object.

We can perform a consistency check inside the constructor and raise an exception if the values are initial.

### 💻 Class Definition

```abap
CLASS lcl_connection DEFINITION.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_carrier_id    TYPE /dmo/carrier_id
        iv_connection_id TYPE /dmo/connection_id
      RAISING cx_abap_invalid_value.

  PRIVATE SECTION.

    DATA:
      carrier_id    TYPE /dmo/carrier_id,
      connection_id TYPE /dmo/connection_id.

ENDCLASS.
```

### 💻 Class Implementation

```abap
CLASS lcl_connection IMPLEMENTATION.

  METHOD constructor.

    IF iv_carrier_id IS INITIAL OR
       iv_connection_id IS INITIAL.

      RAISE EXCEPTION TYPE cx_abap_invalid_value.

    ENDIF.

    carrier_id    = iv_carrier_id.
    connection_id = iv_connection_id.

  ENDMETHOD.

ENDCLASS.
```

🔍 **Explanation**

- If either value is initial, an exception is raised.
- If both values are provided, they are assigned to the attributes.
- An invalid object is not successfully created.

---

### 🔹 Step 5: Handle the Exception During Object Creation

Whenever a constructor can raise an exception, handle it using `TRY...CATCH`.

```abap
TRY.

    DATA(connection) = NEW lcl_connection(
      iv_carrier_id    = 'LH'
      iv_connection_id = '0400'
    ).

  CATCH cx_abap_invalid_value.

    out->write( 'Invalid connection details!' ).

ENDTRY.
```

⚠️ **Important Points**

1. The constructor runs automatically during object creation.
2. You cannot call the constructor explicitly like a normal method.
3. It executes exactly once for each successfully created instance.
4. It can have IMPORTING parameters.
5. It can raise exceptions.
6. ABAP allows only one instance constructor per class.

⚠️ A constructor alone does not prevent later changes. To prevent unrestricted modification, keep attributes PRIVATE and avoid public methods that allow unrestricted changes.

---

### 🔹 Step 6: Initialize a Static Counter

Suppose you want to count how many connection objects have been created.

You can use a static attribute:

```abap
CLASS-DATA conn_counter TYPE i.
```

Increment it inside the instance constructor:

```abap
conn_counter = conn_counter + 1.
```

🔍 **Explanation**

The instance constructor executes for every new object.

For example:

```abap
DATA(connection1) = NEW lcl_connection(
  iv_carrier_id    = 'LH'
  iv_connection_id = '0400'
).

DATA(connection2) = NEW lcl_connection(
  iv_carrier_id    = 'AA'
  iv_connection_id = '0017'
).
```

After these two successful creations, `conn_counter` becomes `2`.

---

### 📘 2. Static Constructor (Class Constructor)

## 🔹 What Is a Static Constructor?

A static constructor is a special method named `CLASS_CONSTRUCTOR`.

It is automatically executed only once when the class is first accessed during program execution.

Unlike the instance constructor, it does not execute every time you create a new object.

### 🔹 Real-Life Example

Imagine a company application.

Before employees start using the application, the system needs to load some common configuration:

- Company name
- Default currency
- Tax settings

These settings need to be initialized only once, not every time a new employee object is created.

This is where a static constructor is useful.

## 🔹 How Does a Static Constructor Work?

### 💻 Class Definition

```abap
CLASS lcl_connection DEFINITION.

  PUBLIC SECTION.

    CLASS-DATA conn_counter TYPE i.

    CLASS-METHODS class_constructor.

ENDCLASS.
```

### 💻 Implementation

```abap
CLASS lcl_connection IMPLEMENTATION.

  METHOD class_constructor.

    conn_counter = 0.

  ENDMETHOD.

ENDCLASS.
```

🔍 **Explanation**

- `CLASS-METHODS` defines a static method.
- `class_constructor` is the reserved name.
- `conn_counter` is initialized to zero.
- The system calls this method automatically.

---

### 🔹 When Does the Static Constructor Execute?

The static constructor executes when the class is first accessed.

Examples:

#### 1. First Object Creation

```abap
DATA(connection) = NEW lcl_connection( ).
```

#### 2. First Call of a Static Method

```abap
lcl_connection=>some_static_method( ).
```

#### 3. First Access to a Public Static Attribute

```abap
DATA(count) = lcl_connection=>conn_counter.
```

In each case, the class constructor executes before the operation that first accesses the class.

### 🔹 Static Constructor Execution

```text
First Access to the Class
          |
          v
  CLASS_CONSTRUCTOR( )
          |
          v
    Class Initialized
          |
          v
   Subsequent Accesses
          |
          v
 Constructor Does Not Run Again
```

## 🔹 Rules of Static Constructor

| Property | Static Constructor |
|---|---|
| Method name | `CLASS_CONSTRUCTOR` |
| Declaration | `CLASS-METHODS` |
| Execution | Once per class per internal session |
| Parameters | Not allowed |
| Exceptions | Not allowed |
| Purpose | Initialize static attributes |

⚠️ Unlike an instance constructor, a static constructor cannot have IMPORTING, EXPORTING, CHANGING parameters or a RAISING clause.

---

### 📘 3. Instance Constructor vs Static Constructor

| Feature | Instance Constructor | Static Constructor |
|---|---|---|
| Method name | `CONSTRUCTOR` | `CLASS_CONSTRUCTOR` |
| Declaration | `METHODS` | `CLASS-METHODS` |
| Execution | Every new instance | Once per class |
| Parameters | IMPORTING allowed | No parameters |
| Exceptions | Allowed | Not allowed |
| Main purpose | Initialize object attributes | Initialize class-level data |

### 🔍 Easy Way to Remember

**Instance Constructor**

Every object

Creates and initializes individual objects.

**Static Constructor**

Once per class

Initializes shared class-level data.

---

### 📘 4. Important ABAP Syntax to Remember

### 🔹 Instance Constructor

```abap
METHODS constructor
  IMPORTING
    iv_value TYPE i.
```

### 🔹 Static Constructor

```abap
CLASS-METHODS class_constructor.
```

### 🔹 Creating an Object Using NEW

```abap
DATA(object) = NEW lcl_connection(
  iv_carrier_id    = 'LH'
  iv_connection_id = '0400'
).
```

⚠️ **Important:** You pass constructor parameters directly inside `NEW`. You do not use the `EXPORTING` keyword.

---

### 📘 5. Important Interview Questions

#### 🔹 Q1. What Is a Constructor in ABAP?

A constructor is a special method that is automatically called by the ABAP runtime system to initialize an object or a class.

#### 🔹 Q2. What Is the Difference Between an Instance and a Static Constructor?

An instance constructor initializes every new object, whereas a static constructor initializes the class only once when it is first accessed.

#### 🔹 Q3. Can a Static Constructor Have Parameters?

No. A static constructor cannot have parameters or exceptions.

#### 🔹 Q4. Can We Call a Constructor Explicitly?

No. The ABAP runtime system calls the constructor automatically.

#### 🔹 Q5. Why Do We Use a Constructor?

Constructors are used to initialize attributes, validate initial values, and ensure that objects start in a consistent state.

---

# 🔑 Key Takeaways

1. A constructor is called automatically by the ABAP runtime.
2. `CONSTRUCTOR` initializes every new object.
3. `CLASS_CONSTRUCTOR` initializes the class once.
4. Instance constructors can receive IMPORTING parameters.
5. Static constructors cannot have parameters or exceptions.
6. Use instance constructors to validate initial object data.
7. Use static constructors to initialize static attributes.
8. Use `TRY...CATCH` when an instance constructor raises exceptions.

---

## 🔍 Quick Revision

**Instance Constructor = Every Object**

**Static Constructor = Once Per Class**

Use constructors to initialize data and maintain consistency in ABAP Object-Oriented Programming.


---

## 📚 References

- [SAP Learning — ABAP Objects and Local Classes](https://learning.sap.com/)
- [SAP ABAP Keyword Documentation](https://help.sap.com/doc/abapdocu_latest_index_htm/latest/en-US/index.htm)

---

## 🎯 Learning Path

**SAP ABAP → Object-Oriented Programming → Classes → Local and Global Classes → Attributes → Visibility Sections**
