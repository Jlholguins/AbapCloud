CLASS zcl_oo_inheritance DEFINITION
  PUBLIC
*  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    DATA: architecture TYPE string VALUE '64 Bits'.

    METHODS: get_architecture RETURNING VALUE(rv_archi) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_oo_inheritance IMPLEMENTATION.
  METHOD get_architecture.
    rv_archi = me->architecture.
  ENDMETHOD.

ENDCLASS.
