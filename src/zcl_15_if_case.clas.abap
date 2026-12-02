CLASS zcl_15_if_case DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_IF_CASE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: num1    TYPE i VALUE 10,
          num2    TYPE i VALUE 3.

    IF num1 > num2.
        out->write( |Zahl1 ist größer| ).
    ELSEIF num1 < num2.
        out->write( |Zahl1 ist kleiner| ).
    ELSE.
        out->write( |Beide Zahlen sind gleich| ).
    ENDIF.


  ENDMETHOD.
ENDCLASS.
