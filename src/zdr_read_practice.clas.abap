CLASS zdr_read_practice DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zdr_read_practice IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.

  read entity zdr_i_travel_u
  by \_booking fields (  AirlineId
                         BookingDate
                         BookingId
                         CustomerId
                         CurrencyCode )
                         with value #( ( %key-TravelId = '0000000002' ) )
                         result data(lt_read_booking_ba)
                         link data(lt_link_table)
                         failed data(ls_failed_rba).
                         out->write( lt_read_booking_ba ).
*READ FROM SORT
*    READ ENTITY  zdr_i_travel_m
*    FROM VALUE #( ( %key-TravelId = '0000005002'
*                    %control = VALUE #( AgencyId = if_abap_behv=>mk-on
*                                        CustomerId = if_abap_behv=>mk-on
*                                        BeginDate  = if_abap_behv=>mk-on ) ) )
*    RESULT DATA(lt_result_short)
*    FAILED DATA(lt_failed_sort).
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_short )  .
*    ENDIF.
**********************************************************************

*    READ ENTITY  zdr_i_travel_m
*    by \_Booking
**    FIELDS ( AgencyId CreatedAt CustomerId )
*    ALL FIELDS
*       WITH VALUE #( ( %key-TravelId = '0000005003' )
*                     ( %key-TravelId = '0000000002 ' ) )
*       RESULT DATA(lt_result_short)
*       FAILED DATA(lt_failed_sort).
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_short )  .
*    ENDIF.
**********************************************************************

*     READ ENTITIES OF zdr_i_travel_m
*     entity zdr_i_travel_m
*     ALL FIELDS
*     WITH VALUE #( ( %key-TravelId = '0000005003' )
*                     ( %key-TravelId = '0000000002 ' ) )
*       RESULT DATA(lt_result_travel)
*
*     ENTITY zdr_i_booking_m
*     ALL FIELDS
*     WITH VALUE #( ( %key-TravelId = '0000005003' )
*                     ( %key-BookingId = '0001 ' ) )
*      result data(lt_result_book)
*       FAILED DATA(lt_failed_sort).
*    IF lt_failed_sort IS NOT INITIAL.
*      out->write( 'Read Failed' ).
*    ELSE.
*      out->write( lt_result_travel )  .
*      out->write( lt_result_book )  .
*    ENDIF.

**********************************************************************

*READ ENTITIES OF zdr_i_travel_m
*  ENTITY Travel
*    ALL FIELDS
*    WITH VALUE #(
*      ( %key-TravelId = '0000005003' )
*      ( %key-TravelId = '0000000002' )
*    )
*    RESULT DATA(lt_result_travel)
*
*  ENTITY zdr_i_booking_m
*    ALL FIELDS
*    WITH VALUE #(
*      ( %key-TravelId  = '0000005003'
*        %key-BookingId = '0001' )
*    )
*    RESULT DATA(lt_result_book)
*    FAILED DATA(lt_failed_sort).
*
*IF lt_failed_sort IS NOT INITIAL.
*  out->write( 'Read Failed' ).
*ELSE.
*  out->write( lt_result_travel ).
*  out->write( lt_result_book ).
*ENDIF.

**********************************************************************

    DATA: it_optab          TYPE abp_behv_retrievals_tab,
          it_travel         TYPE TABLE FOR READ IMPORT zdr_i_travel_m,
          it_travel_result  TYPE TABLE FOR READ RESULT zdr_i_travel_m,
          it_booking        TYPE TABLE FOR READ IMPORT zdr_i_travel_m\_Booking,
          it_booking_result TYPE TABLE FOR READ RESULT zdr_i_travel_m\_Booking.


    it_travel = VALUE #(
      (
        %key-TravelId = '0000005002'
        %control = VALUE #(
          AgencyId   = if_abap_behv=>mk-on
          CustomerId = if_abap_behv=>mk-on
          BeginDate  = if_abap_behv=>mk-on
        ) ) ).

    it_booking = VALUE #(
          (
            %key-TravelId = '0000005002'
            %control = VALUE #(
              BookingDate   = if_abap_behv=>mk-on
             BookingStatus = if_abap_behv=>mk-on
             BookingId  = if_abap_behv=>mk-on
            ) ) ).

    it_optab = VALUE #(
      (
        op          = if_abap_behv=>op-r-read
        entity_name = 'ZDR_I_TRAVEL_M'
        instances   = REF #( it_travel )
        results     = REF #( it_travel_result ) )

       (
        op          = if_abap_behv=>op-r-read_ba
        entity_name = 'ZDR_I_travel_M'
        sub_name    = '_Booking'
        instances   = REF #( it_booking )
        results     = REF #( it_booking_result ) )

       ).

    READ ENTITIES
      OPERATIONS it_optab
      FAILED DATA(lt_failed).

    IF lt_failed IS NOT INITIAL.
      out->write( 'READ FAILED' ).
    ELSE.
      out->write( it_travel_result ).
      out->write( it_booking_result ).
    ENDIF.


  ENDMETHOD.

ENDCLASS.
