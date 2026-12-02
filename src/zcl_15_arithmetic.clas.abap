CLASS zcl_15_arithmetic DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_ARITHMETIC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: gv_num1    TYPE i,
          gv_num2    TYPE i,
          gv_result  TYPE p LENGTH 16 DECIMALS 2,
          gv_result2 TYPE p LENGTH 16 DECIMALS 1.

    gv_num1 = 5.
    gv_num2 = 6.

    gv_result = gv_num1 * gv_num2.
    out->write( gv_result ).

    gv_result = ( gv_num1 + gv_num2 ) / 3.
    out->write( gv_result ).

    gv_result = ( 2 * gv_num1 + 3 * gv_num2 ) / 5.
    out->write( gv_result ).

    gv_result2 = ( gv_num1 + gv_num2 ) / 3.
    out->write( gv_result2 ).

    gv_result = ( gv_num1 + gv_num2 ) div 3.
    out->write( gv_result ).

    gv_result = ( gv_num1 + gv_num2 ) mod 3.
    out->write( gv_result ).

    DATA: gv_num3 TYPE i VALUE -8,
          gv_num4 TYPE i VALUE 3,
          gv_result3 TYPE p LENGTH 8 DECIMALS 2.

          gv_result3 = gv_num3 / gv_num4.

          DATA(output) = |{ gv_num3 } / { gv_num4 } = { gv_result3 }|.

     out->write( gv_result3 ).

  ENDMETHOD.
ENDCLASS.
