  METHOD if_oo_adt_classrun~main.

    DATA connection TYPE REF TO lcl_connection.
    DATA connections TYPE TABLE OF REF TO lcl_connection.

* 1st Instance
**********************************************************************
    connection = NEW #(  ).
    TRY.
        connection->set_attributes(
            EXPORTING
              i_carrier_id = 'LH'
              i_connection_id = '0500'
         ).

        APPEND connection TO connections.

     CATCH CX_ABAP_INVALID_VALUE.
       out->write( `Method call failed` ).
*       MESSAGE 'Carrier ID or Connection ID must not be empty.' TYPE 'W'.
     ENDTRY.

* 2nd Instance
**********************************************************************
    connection = NEW #(  ).
    TRY.
        connection->set_attributes(
            EXPORTING
              i_carrier_id = 'AA'
              i_connection_id = '0600'
         ).

        APPEND connection TO connections.

     CATCH CX_ABAP_INVALID_VALUE.
       out->write( `Method call failed` ).
*       MESSAGE 'Carrier ID or Connection ID must not be empty.' TYPE 'W'.
     ENDTRY.

* 3rd Instance
**********************************************************************
    connection = NEW #(  ).
    TRY.
        connection->set_attributes(
            EXPORTING
              i_carrier_id = 'SQ'
              i_connection_id = '0700'
         ).

        APPEND connection TO connections.

     CATCH CX_ABAP_INVALID_VALUE.
       out->write( `Method call failed` ).
*       MESSAGE 'Carrier ID or Connection ID must not be empty.' TYPE 'W'.
     ENDTRY.

* Output
*******************************************************************************
    LOOP AT connections INTO connection.
      out->write( connection->get_output(  ) ).
    ENDLOOP.

  ENDMETHOD.
