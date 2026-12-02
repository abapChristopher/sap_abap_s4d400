CLASS zcl_15_select DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_SELECT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA airport_from_id TYPE /dmo/airport_from_id.

    SELECT SINGLE
         FROM /dmo/connection
       FIELDS airport_from_id
        WHERE carrier_id = 'LH'
          AND connection_id = '0400'
         INTO @airport_from_id.

    out->write( airport_from_id ).

**********************************************************************

    DATA airport_to_id TYPE /dmo/airport_to_id.

    SELECT SINGLE
         FROM /dmo/connection
       FIELDS airport_from_id, airport_to_id
        WHERE carrier_id = 'LH'
          AND connection_id = '0400'
         INTO ( @airport_from_id, @airport_to_id ).

    IF sy-subrc <> 0.
      out->write( |Dieser Datensatz existiert nicht!| ).
    ELSE.
      out->write( airport_from_id && | | && airport_to_id ).
    ENDIF.

**********************************************************************

    DATA connect TYPE /dmo/connection.

    SELECT SINGLE *
         FROM /dmo/connection
        WHERE carrier_id = 'LH'
          AND connection_id = '0400'
         INTO @connect.

    IF sy-subrc <> 0.
      out->write( |Dieser Datensatz existiert nicht!| ).
    ELSE.
      out->write( connect ).
    ENDIF.

**********************************************************************

    SELECT *
        FROM /dmo/connection
       WHERE carrier_id = 'LH'
        INTO @connect.
      out->write( connect ).
    ENDSELECT.

**********************************************************************




  ENDMETHOD.
ENDCLASS.
