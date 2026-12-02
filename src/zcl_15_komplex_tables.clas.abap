CLASS zcl_15_komplex_tables DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_15_KOMPLEX_TABLES IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.


    TYPES: BEGIN OF st_connection,            " Lokale Definition einer Deklarierten Struktur
             carrier_id      TYPE /dmo/carrier_id,
             connection_id   TYPE /dmo/connection_id,
             airport_from_id TYPE /dmo/airport_from_id,
             airport_to_id   TYPE /dmo/airport_to_id,
             carrier_name    TYPE /dmo/carrier_name,
           END OF st_connection.

    TYPES tt_connections TYPE STANDARD TABLE OF st_connection   " Lokaler Tabellentyp mit dem Zeilentyp der lokalen Struktur
                         WITH NON-UNIQUE KEY carrier_id connection_id.

    DATA connections TYPE tt_connections.     " Interne Tabelle auf lokal erstellter Tabelle tt_connections

    DATA connection LIKE LINE OF connections.

    connection-carrier_id = 'LH'.
    connection-connection_id = 0400.
    connection-airport_from_id = 'HAJ'.
    connection-airport_to_id = 'BKK'.
    connection-carrier_name = 'Lufthansa'.

    APPEND connection TO connections.

    connection-carrier_id = 'AA'.
    connection-connection_id = 0017.
    connection-airport_from_id = 'JFK'.
    connection-airport_to_id = 'PSG'.
    connection-carrier_name = 'American Airlines'.

    APPEND VALUE #( carrier_id = 'UA'
                    connection_id = 5205
                    airport_from_id = 'BER'
                    airport_to_id = 'FRA'
                    carrier_name = 'United Airlines'
    ) TO connections.

    DELETE connections WHERE carrier_id = 'AA'.

    INSERT connection INTO TABLE connections.

    out->write( connections ).

******************************************************************************

    DATA carriers TYPE tt_connections.
    DATA carrier TYPE /dmo/t_flight.

    carriers = VALUE #(  ( carrier_id = 'AA' carrier_name = 'American Airlines' )
                         ( carrier_id = 'LH' carrier_name = 'Lufthansa' )
                         ( carrier_id = 'UA' carrier_name = 'United Airlines' ) ).

    carrier = CORRESPONDING #( carriers ).

    out->write( carrier ).

**********************************************************************

    connection = connections[ carrier_id = 'AA' ].
    connection-airport_to_id = 'NAR'.

    MODIFY TABLE connections FROM connection.

    out->write( connections ).

  ENDMETHOD.
ENDCLASS.
