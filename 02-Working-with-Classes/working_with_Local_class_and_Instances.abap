  METHOD if_oo_adt_classrun~main.

*  DATA connection TYPE REF TO lcl_connection.  "Created an Instance
*
*  connection = NEW #(  ).
*
*  Connection->employee_id = '101'.
*  Connection->employee_name = 'Dev'.
*  lcl_connection=>company_name = 'Jin Hits'.

*---------------------------------------------------------------------------------------------------------------------*
* Task : Creating more instances of your local class and store the references to these instances in an internal table.
*---------------------------------------------------------------------------------------------------------------------*
   DATA connection TYPE REF TO lcl_connection.
   DATA connections TYPE TABLE OF REF TO lcl_connection.

*  1st instance
*****************************************************************
   connection = NEW #(  ).

   connection->employee_id = '103'.
   connection->employee_name = 'Jagu'.

   APPEND connection TO connections. "appending the object reference to the internal table.

*  2nd instance
****************************************************************
   connection = NEW #(  ).

   connection->employee_id = '105'.
   connection->employee_name = 'Ishan'.

   APPEND connection TO connections.

*  3rd instance
***************************************************************
   connection = NEW #(  ).

   connection->employee_id = '106'.
   connection->employee_name = 'Aisha'.

   APPEND connection TO connections.

  ENDMETHOD.
