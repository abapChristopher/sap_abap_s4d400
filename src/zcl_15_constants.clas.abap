CLASS zcl_15_constants DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_CONSTANTS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    CONSTANTS const1 TYPE i VALUE 123456.
    CONSTANTS const2 TYPE string VALUE 'Hallo Chris'.
    CONSTANTS const3 TYPE string VALUE IS INITIAL.

    out->write( const1 && | | && const2 && | | && const3 ).

  ENDMETHOD.
ENDCLASS.
