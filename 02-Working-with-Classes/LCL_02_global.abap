*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
class lcl_connection definition.

  public section.

  DATA carrier_id TYPE c LENGTH 2.
  DATA connection_id TYPE i.

* 1. define instance methods
**********************************************************************
  METHODS set_attributes
       IMPORTING
          i_carrier_id TYPE c
          i_connection_id TYPE i
       RAISING
          CX_ABAP_INVALID_VALUE.

  METHODS get_output RETURNING VALUE(r_output) TYPE string_table.

  protected section.
  private section.

endclass.




class lcl_connection implementation.

* 2. Implement Methods
**********************************************************************
  method get_output.
    APPEND |--------------------------------------| TO r_output.
    APPEND | Carrier ID :       { carrier_id    } | TO r_output.
    APPEND | Connection ID :    { connection_id } | TO r_output.
    APPEND |--------------------------------------| TO r_output.
  endmethod.

"----------------------------------------------------------------------------------------
" If either of the two importing parameters is empty (IS INITIAL),
" raise exception CX_ABAP_INVALID_VALUE.
" Otherwise, fill the two instance attributes with the values of the importing parameters.
"----------------------------------------------------------------------------------------
  method set_attributes.
    IF i_carrier_id IS INITIAL OR i_connection_id IS INITIAL.
      RAISE EXCEPTION TYPE CX_ABAP_INVALID_VALUE.

    ENDIF.

    carrier_id = i_carrier_id.
    connection_id = i_connection_id.

  endmethod.

endclass.
