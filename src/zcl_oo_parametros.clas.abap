CLASS zcl_oo_parametros DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    " Methods
    METHODS:

      get_flights IMPORTING iv_flight       TYPE /dmo/travel_id
                            iv_agency       TYPE /dmo/agency_id
                  RETURNING VALUE(rv_exist) TYPE charcentryisnotformatctrld.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_oo_parametros IMPLEMENTATION.
  METHOD get_flights.
     select single from /dmo/travel
     fieldS *
     where travel_id = @iv_flight
     into @data(lv_travel).

rv_exist = xsdbool( sy-subrc = 0 ).

  ENDMETHOD.

ENDCLASS.
