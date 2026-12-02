CLASS zcl_15_tables DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_TABLES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA name TYPE c LENGTH 25.

    DATA table TYPE TABLE OF string.

    name = 'Chris'.
    APPEND name TO table.

    name = 'Foo'.
    APPEND name TO table.

    name = 'Bar'.
    APPEND name TO table.

    name = table[ 2 ].

*    out->write( name ).
**********************************************************************

    DATA num TYPE i VALUE 1234.
    DATA numtab TYPE TABLE OF i.

    APPEND 1234 TO numtab.
    APPEND 5678 TO numtab.
    APPEND 9120 TO numtab.
    APPEND 1597 TO numtab.

    READ TABLE numtab WITH KEY table_line = 9120 INTO num.

    IF sy-subrc = 0.
        out->write( |Pos: { sy-tabix } | ).
    ENDIF.

    LOOP AT numtab INTO num.
        out->write( |Index: { sy-tabix }. Val: { num }| ).
    ENDLOOP.

**********************************************************************

    DATA fluege TYPE /dmo/t_flight.
    DATA flug TYPE /dmo/flight.

*    out->write( flug ).
**********************************************************************


  ENDMETHOD.
ENDCLASS.
