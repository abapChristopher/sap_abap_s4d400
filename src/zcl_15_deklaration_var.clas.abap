CLASS zcl_15_deklaration_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_DEKLARATION_VAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES c_type TYPE c LENGTH 11.
  TYPES p_type TYPE p LENGTH 3 DECIMALS 2.

  DATA nachname TYPE c_type.
  DATA vorname TYPE c_type.

  nachname = 'Wolfarth'.
  vorname = 'Christopher'.

  DATA var1 TYPE i.
  DATA var2 TYPE string.
  DATA var3 TYPE string VALUE 'Hello World'.
  DATA var4 TYPE c_type.
  DATA flghfn TYPE /dmo/Airport_id.

  flghfn = 'LAX'.

  out->write( vorname && | | && nachname && | | && flghfn ).

  ENDMETHOD.
ENDCLASS.
