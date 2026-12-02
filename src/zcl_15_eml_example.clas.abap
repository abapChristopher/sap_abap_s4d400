CLASS zcl_15_eml_example DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_EML_EXAMPLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*
*    DATA input_keys TYPE TABLE FOR READ IMPORT /DMO/I_AgencyTP.
*    DATA result_tab TYPE TABLE FOR READ RESULT /DMO/I_AgencyTP.
*    DATA update_tab TYPE TABLE FOR UPDATE /DMO/I_AgencyTP.
*
*    input_keys = VALUE #( ( agencyID = '070050' ) ).
*
*    READ ENTITIES OF /DMO/I_AgencyTP
*            ENTITY /DMO/Agency
*            ALL FIELDS
*            WITH input_keys
*            RESULT result_tab.
*
*    MODIFY ENTITIES OF /DMO/I_AgencyTP
*            ENTITY /DMO/Agency
*            UPDATE
*            FIELDS ( name )
*            WITH update_tab.
*
*    COMMIT ENTITIES.
*

    DATA agencies_upd TYPE TABLE FOR UPDATE /DMO/I_AgencyTP.

    agencies_upd = VALUE #( ( agencyID = '070015' name = 'Mustermann Reisen' ) ).

    MODIFY ENTITIES OF /DMO/I_AgencyTP
           ENTITY /DMO/Agency
           UPDATE
           FIELDS ( name )
           WITH agencies_upd.

    COMMIT ENTITIES.

    out->write( agencies_upd ).

  ENDMETHOD.
ENDCLASS.
