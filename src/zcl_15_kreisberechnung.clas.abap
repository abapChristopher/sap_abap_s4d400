CLASS zcl_15_kreisberechnung DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_KREISBERECHNUNG IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA: kreis  TYPE f,
          radius TYPE f,
          area   TYPE f,
          dia    TYPE f.

    radius = 15.

    kreis = lcl_kreis=>umfang( radius ).
    area = lcl_kreis=>flaeche( radius ).
    dia = lcl_kreis=>durch( radius ).

    out->write( |Radius: { radius }| && | Durchmesser: { dia }| && | Umfang: { kreis }| && | Flaeche: { area }| ).

  ENDMETHOD.
ENDCLASS.
