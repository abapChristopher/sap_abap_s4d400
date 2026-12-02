CLASS zcl_15_hello_world DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_HELLO_WORLD IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA name TYPE c LENGTH 10.
    DATA text TYPE string.

    CONCATENATE 'Hallo Chris' name INTO text.

    out->write( text ).

    text = 'Hello'.
    text = name.

    text = replace( val = 'Hello World'
                    sub = 'Welt'
                    with = name ).

    out->write( text ).


    text = COND #( WHEN text = 'Hello World' THEN 'Hallo Peter' && name ELSE text ).

    out->write( text ).



  ENDMETHOD.
ENDCLASS.
