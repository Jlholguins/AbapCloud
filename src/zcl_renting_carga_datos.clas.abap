CLASS zcl_renting_carga_datos DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_renting_carga_datos IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
*    out->write( 'Test out run'  ).
*    DATA(lo_instance) = NEW zcl_oo_instances(   ).
**    IF lo_instance->get_flights(
*         iv_flight = '00000009'
*         iv_agency = '000002'
*       ) = abap_true.
*
*    out->write( zcl_oo_instances=>log ).
*    ELSE.
*      out->write( 'No Existe' ).
*    ENDIF.
** Heritance
    DATA(lo_instance) = NEW zcl_oo_heritance( ).
    out->write( lo_instance->get_architecture( ) ).
  ENDMETHOD.
ENDCLASS.
