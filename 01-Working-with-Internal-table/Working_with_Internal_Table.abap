  METHOD if_oo_adt_classrun~main.

*  out->write(  `-----------------------------------` ).
*  out->write( 'Working with Internal Table : ' ).
*  out->write(  `-----------------------------------` ).
*
    "1. Define the structure
*    TYPES: BEGIN OF ty_employee,
*             emp_id   TYPE i,
*             emp_name TYPE string,
*             salary   TYPE i,
*           END OF ty_employee.
*
    "2. Declare the internal table
*    DATA lt_employee TYPE TABLE OF ty_employee.
*
    "3. Insert records into internal table
*   lt_employee = VALUE #(
*   ( emp_id = 101 emp_name = 'Amit'  salary = 25000 )
*   ( emp_id = 102 emp_name = 'Priya' salary = 30000 )
*   ( emp_id = 103 emp_name = 'Rahul' salary = 28000 )
*    ).

    "4. Displaying the records
*   out->write( data = lt_employee
*               name = 'Employee Record' ).

    "5. Loop with explicit declaration
*    DATA : wa_employee TYPE ty_employee.
*    LOOP AT lt_employee INTO wa_employee.
*       out->write( | { wa_employee-emp_id }, { wa_employee-emp_name }, { wa_employee-salary }| ).
*    ENDLOOP.

    "6. Loop with inline declaration
*    LOOP AT lt_employee INTO DATA(wa_employee).
*       out->write( | { wa_employee-emp_id }, { wa_employee-emp_name }, { wa_employee-salary }| ).
*    ENDLOOP.

*----------------------------------------------------------------------------------------------------*
* Task 1: Calculate the Numbers
* In your own package, create a new global class.
* Define a constant for the number of iterations and an internal table for the Fibonacci numbers.
* Then calculate the Fibonacci numbers in an iteration and store them in the internal table.
*----------------------------------------------------------------------------------------------------*
    CONSTANTS max_count TYPE i VALUE 11.
    DATA : numbers TYPE TABLE OF i.
    DATA : output TYPE TABLE OF STRING.

    DO max_count TIMES.
      CASE sy-index.
        WHEN 1.
          APPEND 0 TO numbers.
        WHEN 2.
          APPEND 1 TO numbers.
        WHEN OTHERS.
           APPEND numbers[  sy-index - 2 ] + numbers[  sy-index - 1 ] TO numbers.
      ENDCASE.
    ENDDO.

    DATA(counter) = 0.
    LOOP AT numbers INTO DATA(wa_number).
      counter = counter + 1.
      APPEND |{ counter WIDTH = 4 ALIGN = LEFT }: { wa_number WIDTH = 10 ALIGN = RIGHT }| TO output.
    ENDLOOP.

    out->write(
         data   = output
         name   = |The first { max_count } Fibonacci Numbers|
                ) .

  ENDMETHOD.
