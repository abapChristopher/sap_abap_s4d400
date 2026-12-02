CLASS zcl_15_zeichentemplates DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_ZEICHENTEMPLATES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: gv_num1    TYPE i VALUE 5,
          gv_num2    TYPE i VALUE 6,
          gv_result  TYPE p LENGTH 5 DECIMALS 2,
          curr_code TYPE c LENGTH 3 VALUE 'USD',
          gv_date TYPE d VALUE '20261022'.

    DATA: gv_text TYPE string.
          gv_text = |Hallo Chris|.

          out->write( gv_text ).

          out->write( |{ gv_num1 + gv_num2 }| ).
          out->write( |Gesamt: { gv_num1 + gv_num2 } EUR| ).
          out->write( |Gesamt: { gv_num1 + gv_num2 } { curr_code }| ).

          out->write( |{ gv_date }| ).
          out->write( |{ gv_date DATE = ISO }| ).
          out->write( |{ gv_date DATE = USER }| ).

  ENDMETHOD.
ENDCLASS.
