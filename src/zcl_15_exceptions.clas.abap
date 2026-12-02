CLASS zcl_15_exceptions DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_EXCEPTIONS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* 1.
*    DATA: num1    TYPE i VALUE 6,
*          num2    TYPE i VALUE 0,
*          result  TYPE p.
*
*    result = num1 / num2.
*
*    out->write( result ).
*

*2.
*     DATA: target TYPE i,
*           source TYPE string VALUE 'foo'.
*
*           target = source.
*
*     out->write( '' ).

*3.
      DATA: num  TYPE i,
            nums TYPE TABLE OF i.

      num = 420.
      APPEND num to nums.

      num = 6767.
      APPEND num to nums.

      num = 1337.
      APPEND num to nums.

      CLEAR nums.

      num = nums[ 1 ].

      out->write( num ).

  ENDMETHOD.
ENDCLASS.
