CLASS zcl_15_methods DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_METHODS IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA  carrier_id    TYPE /dmo/carrier_id.
    DATA  connection_id TYPE /dmo/connection_id.
    DATA connection TYPE REF TO lcl_connection.
    DATA connections TYPE TABLE OF REF TO lcl_connection.

    TRY.
        connection = NEW #(
            i_carrier_id = 'LH'
            i_connection_id = '0400'
        ).
        APPEND connection TO connections.
      CATCH cx_abap_invalid_value.
        out->write( 'Method call failed' ).
    ENDTRY.


    TRY.
        connection = NEW #(
            i_carrier_id = 'AA'
            i_connection_id = '0017'
        ).
        APPEND connection TO connections.
      CATCH cx_abap_invalid_value.
        out->write( 'Method call failed' ).
    ENDTRY.


    TRY.
        connection = NEW #(
            i_carrier_id = 'SQ'
            i_connection_id = '0001'
        ).
        APPEND connection TO connections.
      CATCH cx_abap_invalid_value.
        out->write( 'Method call failed' ).
    ENDTRY.


    TRY.
        connection = NEW #(
           i_carrier_id = 'TE'
           i_connection_id = '5506'
       ).
        APPEND connection TO connections.
      CATCH cx_abap_invalid_value.
        out->write( 'Method call failed' ).
    ENDTRY.


    LOOP AT connections INTO connection.
      connection->get_attributes(
          IMPORTING
              e_carrier_id = carrier_id
              e_connection_id = connection_id ).
      out->write( |Flug Verbindungen { carrier_id } { connection_id } | ).
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
