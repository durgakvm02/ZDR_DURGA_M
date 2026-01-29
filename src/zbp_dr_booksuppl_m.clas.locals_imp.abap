CLASS lhc_zdr_i_booksuppl_m DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS ValidateCurrencyCode FOR VALIDATE ON SAVE
      IMPORTING keys FOR ZDR_I_BOOKSUPPL_M~ValidateCurrencyCode.

    METHODS ValidatePrice FOR VALIDATE ON SAVE
      IMPORTING keys FOR ZDR_I_BOOKSUPPL_M~ValidatePrice.
    METHODS CalculateTotalPrice FOR DETERMINE ON MODIFY
      IMPORTING keys FOR ZDR_I_BOOKSUPPL_M~CalculateTotalPrice.

ENDCLASS.

CLASS lhc_zdr_i_booksuppl_m IMPLEMENTATION.

  METHOD ValidateCurrencyCode.
  ENDMETHOD.

**********************************************************************

  METHOD ValidatePrice.
  ENDMETHOD.

**********************************************************************

  METHOD CalculateTotalPrice.
  data : lt_travel tYPE stANDARD TABLE OF zdr_i_travel_m with uNIQUE hASHED KEY key coMPONENTS TravelId.

  lt_travel = corRESPONDING #( keys discarding duplicates mapping TravelId = TravelId ).
   MODIFY ENTITIES OF zdr_i_travel_m IN LOCAL MODE
    ENTITY zdr_i_travel_m
    EXECUTE recalcTotPrice
    FROM CORRESPONDING #( lt_travel ).
  ENDMETHOD.

ENDCLASS.

*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
