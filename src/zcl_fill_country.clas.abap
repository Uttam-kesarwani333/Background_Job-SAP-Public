CLASS zcl_fill_country DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.



CLASS ZCL_FILL_COUNTRY IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA : gt_country TYPE STANDARD TABLE OF ztab_country.

    " Delete existing entries
   DELETE FROM ztab_country.

    " Fill internal table with country data
     gt_country = VALUE #(
      ( country = 'IND' countryname = 'India' )
      ( country = 'USA' countryname = 'United States' )
      ( country = 'DEU' countryname = 'Germany' )
      ( country = 'FRA' countryname = 'France' )
      ( country = 'BRA' countryname = 'Brazil' )
      ( country = 'JPN' countryname = 'Japan' )
      ( country = 'AUS' countryname = 'Australia' )
      ( country = 'ZAF' countryname = 'South Africa' )
      ( country = 'CAN' countryname = 'Canada' )
      ( country = 'SGP' countryname = 'Singapore' )
    ).
    " Insert into database table
    INSERT ztab_country FROM TABLE @gt_country.

    " Output message
    out->write( 'Countries added successfully.' ).

  ENDMETHOD.
ENDCLASS.
