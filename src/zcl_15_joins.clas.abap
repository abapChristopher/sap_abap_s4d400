CLASS zcl_15_joins DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_JOINS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA connection TYPE /dmo/connection.

    SELECT SINGLE
    FROM /dmo/connection AS c
    LEFT OUTER JOIN /dmo/airport AS f
                 ON c~airport_from_id = f~airport_id
    FIELDS  c~carrier_id, c~connection_id,
            c~airport_from_id, c~airport_to_id,
            f~name AS Flughafenname
    WHERE carrier_id = 'LH'
    INTO @DATA(connection_join).


    out->write( '---------------------------------------------------------' ).
    out->write( connection_join ).

**********************************************************************



  ENDMETHOD.
ENDCLASS.
