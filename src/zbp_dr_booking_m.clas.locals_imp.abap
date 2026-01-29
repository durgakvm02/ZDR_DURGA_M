CLASS lhc_zdr_i_booking_m DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS earlynumbering_cba_Bookingsupp FOR NUMBERING
      IMPORTING entities FOR CREATE zdr_i_booking_m\_Bookingsuppl.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zdr_i_booking_m RESULT result.
    METHODS validateconnection FOR VALIDATE ON SAVE
      IMPORTING keys FOR zdr_i_booking_m~validateconnection.

    METHODS validatecurrencycode FOR VALIDATE ON SAVE
      IMPORTING keys FOR zdr_i_booking_m~validatecurrencycode.

    METHODS validatecustomer FOR VALIDATE ON SAVE
      IMPORTING keys FOR zdr_i_booking_m~validatecustomer.

    METHODS validateflightprice FOR VALIDATE ON SAVE
      IMPORTING keys FOR zdr_i_booking_m~validateflightprice.

    METHODS validatestatus FOR VALIDATE ON SAVE
      IMPORTING keys FOR zdr_i_booking_m~validatestatus.
    METHODS calculatetotalprice FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zdr_i_booking_m~calculatetotalprice.

ENDCLASS.

CLASS lhc_zdr_i_booking_m IMPLEMENTATION.

  METHOD earlynumbering_cba_Bookingsupp.

    DATA : max_booking_suppl_id TYPE /dmo/booking_supplement_id.
    READ ENTITIES OF zdr_i_travel_m IN LOCAL MODE
    ENTITY zdr_i_booking_m BY \_Bookingsuppl
    FROM CORRESPONDING #( entities )
    LINK DATA(booking_supplements).
    LOOP AT entities ASSIGNING FIELD-SYMBOL(<booking_group>)
         GROUP BY <booking_group>-%tky.
      max_booking_suppl_id = REDUCE #( INIT max = CONV /dmo/booking_supplement_id( '0' )
          FOR BookSuppl IN booking_supplements USING KEY entity
          WHERE ( Source-TravelId = <booking_group>-TravelId
          AND source-BookingId = <booking_group>-BookingId )
          NEXT max = COND /dmo/booking_supplement_id(
          WHEN booksuppl-target-BookingSupplementId > max
          THEN booksuppl-target-BookingSupplementId
          ELSE max ) ).

      max_booking_suppl_id = REDUCE #( INIT max = max_booking_suppl_id
       FOR entity IN entities USING KEY entity
       WHERE ( TravelId = <booking_group>-TravelId
       AND BookingId = <booking_group>-BookingId )
       FOR target IN entity-%target
       NEXT max = COND /dmo/booking_supplement_id(
       WHEN target-BookingSupplementId > max
       THEN target-BookingSupplementId
       ELSE max ) ).

      LOOP AT entities ASSIGNING FIELD-SYMBOL(<booking>) USING KEY entity
             WHERE TravelId = <booking_group>-TravelId
             AND BookingId = <booking_group>-BookingId.
        LOOP AT <booking>-%target ASSIGNING FIELD-SYMBOL(<booksuppl_wo_numbers>).
          APPEND CORRESPONDING #( <booksuppl_wo_numbers> ) TO
          mapped-zdr_i_booksuppl_m ASSIGNING FIELD-SYMBOL(<mapped_booksuppl>).
          IF <booksuppl_wo_numbers>-BookingSupplementId IS INITIAL.
            max_booking_suppl_id += 10.
            <mapped_booksuppl>-BookingSupplementId = max_booking_suppl_id.
          ENDIF.
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

**********************************************************************

  METHOD get_instance_features.
    READ ENTITIES OF zdr_i_travel_m IN LOCAL MODE
     ENTITY zdr_i_travel_m BY \_Booking
     FIELDS ( TravelId BookingStatus )
     WITH CORRESPONDING #( keys )
     RESULT DATA(lt_Booking).

    result = VALUE #( FOR ls_Booking IN lt_booking
                      (  %tky = ls_booking-%tky
                      %features-%assoc-_bookingsuppl = COND #( WHEN ls_booking-BookingStatus = 'X'
                                                                 THEN if_abap_behv=>fc-o-disabled
                                                                 ELSE if_abap_behv=>fc-o-enabled )
                      ) ).
  ENDMETHOD.

**********************************************************************

  METHOD ValidateConnection.
  ENDMETHOD.

**********************************************************************

  METHOD ValidateCurrencyCode.
  ENDMETHOD.

**********************************************************************

  METHOD ValidateCustomer.
  ENDMETHOD.

**********************************************************************

  METHOD ValidateFlightPrice.
  ENDMETHOD.

**********************************************************************

  METHOD ValidateStatus.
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
