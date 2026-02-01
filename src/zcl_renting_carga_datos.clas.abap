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
  out->write( 'Test out run'  ).
  ENDMETHOD.
ENDCLASS.
