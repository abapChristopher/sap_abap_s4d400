CLASS zcl_15_strukt_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_STRUKT_VAR IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    TYPES: BEGIN OF st_connection,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             carrier_name    TYPE /dmo/carrier_name,
           END OF st_connection.

    TYPES: BEGIN OF st_connection_nested,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             message         TYPE symsg,
             carrier_name    TYPE /dmo/carrier_name,
           END OF st_connection_nested.

    DATA connection TYPE st_connection.
    DATA connection_nested TYPE st_connection_nested.

*    SELECT SINGLE
*        FROM /DMO/I_Connection
*      FIELDS DepartureAirport, DestinationAirport, \_Airline-Name
*       WHERE AirlineID = 'LH'
*         AND ConnectionID = '0400'
*        INTO @connection.

    connection_nested-airport_from_id = 'HAJ'.
    connection_nested-airport_to_id   = 'BKK'.
    connection_nested-carrier_name    = 'Lufthansa'.

    connection_nested-message-msgty   = 'E'.
    connection_nested-message-msgid   = '1337'.
    connection_nested-message-msgno   = '420'.

*    out->write( '---------------------------------------------------------' ).
*    out->write( connection ).

**********************************************************************

    connection = VALUE #( airport_from_id = 'FRA'
                          airport_to_id   = 'JFK'
                          carrier_name    = 'Singaporean Airlines' ).

    connection_nested = CORRESPONDING #( connection ).

    out->write( '---------------------------------------------------------' ).
    out->write( connection_nested ).

**********************************************************************


  ENDMETHOD.
ENDCLASS.
