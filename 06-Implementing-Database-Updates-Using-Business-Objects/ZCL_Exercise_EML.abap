CLASS zcl_4622_eml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_4622_eml IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

* step 1 - Declared an internal table with the correct derived type
*          for an EML update of entity /DMO/I_AgencyTP
*************************************************************************
  DATA agencies_upd TYPE TABLE FOR UPDATE /DMO/I_AgencyTP.


* Step 2 - Fill the internal table with a single line containing
*************************************************************************
  agencies_upd = VALUE #( ( AgencyID = '070046'  name = 'Naysha' ) ).


* Step 3 - Implement an EML statement MODIFY ENTITIES for the business
*          object interface /DMO/I_AgencyTP. Update the data of the root
*          entity, ensuring that only the field NAME is changed.
*************************************************************************
   MODIFY ENTITIES OF /DMO/I_AgencyTP
      ENTITY /dmo/agency
      UPDATE FIELDS ( name )
        WITH agencies_upd.

   COMMIT ENTITIES.

   out->write( `Method execution finished!` ).

  ENDMETHOD.

ENDCLASS.
