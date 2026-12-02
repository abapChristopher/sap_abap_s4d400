*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_kreis DEFINITION CREATE PUBLIC.

  PUBLIC SECTION.

    CONSTANTS pi TYPE f VALUE '3.14159265358979233'.

    CLASS-METHODS: umfang IMPORTING radius TYPE f RETURNING VALUE(u) TYPE f.
    CLASS-METHODS: flaeche IMPORTING radius TYPE f RETURNING VALUE(f) TYPE f.
    CLASS-METHODS: durch IMPORTING radius TYPE f RETURNING VALUE(d) TYPE f.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS lcl_kreis IMPLEMENTATION.

  METHOD umfang.

    u = 2 * pi * radius.

  ENDMETHOD.

  METHOD flaeche.

    f = pi + radius ** 2.

  ENDMETHOD.

  METHOD durch.

    d = 2 * radius.

  ENDMETHOD.

ENDCLASS.
