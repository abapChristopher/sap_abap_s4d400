CLASS zcl_15_corresponding DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_CORRESPONDING IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF st_connection,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             carrier_name    TYPE /dmo/carrier_name,
           END OF st_connection.

    DATA connection_short TYPE st_connection.

    DATA connection TYPE /dmo/connection.

    SELECT SINGLE
    FROM /dmo/connection
    FIELDS *
    WHERE carrier_id = 'LH'
    INTO CORRESPONDING FIELDS OF @connection_short.

    out->write( '---------------------------------------------------------' ).
    out->write( connection ).

**********************************************************************

    SELECT SINGLE
    FROM /dmo/i_connection
    FIELDS DepartureAirport,
           DestinationAirport AS ArrivalAirport,
           \_Airline-Name AS AirlineName
    WHERE AirlineID = 'LH'
    INTO @DATA(connection2).

    out->write( '---------------------------------------------------------' ).
    out->write( connection2 ).

  ENDMETHOD.
ENDCLASS.
