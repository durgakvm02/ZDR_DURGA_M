CLASS zdr_modify_practice DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zdr_modify_practice IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
*********************MODIFY ENTITY,ENTITIES,FIELD_SPEC***************************
**1->.....{FROM FIELDS_TAB}.....**


*    DATA : lt_book TYPE TABLE FOR CREATE zdr_i_travel_m\_Booking.
*    MODIFY ENTITY zdr_i_travel_m
*      CREATE FROM VALUE #(
*          ( %cid = 'cid1'
*            %data-BeginDate = '20251215'
*            %control-BeginDate = if_abap_behv=>mk-on ) )
*
*            CREATE BY \_Booking
*              FROM VALUE #( ( %cid_ref = 'cid1'
*                              %target = VALUE #( (
*                                        %cid = 'cid11'
*                                        %data-BookingDate = '20251215'
*                                        %control-BookingDate = if_abap_behv=>mk-on
*                                        ) )
*                                         ) )
*      FAILED FINAL(it_failed)
*      MAPPED FINAL(it_mapped)
*      REPORTED FINAL(it_result).

*    IF it_failed IS NOT INITIAL.
*      out->write( it_failed ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.

*   modify entity zdr_i_booking_m
*   delete from value #( ( %key-TravelId = '0000000000'
*                          %key-BookingId = '0010' ) )
*   FAILED FINAL(it_failed1)
*      MAPPED FINAL(it_mapped1)
*      REPORTED FINAL(it_result1).
*
*    IF it_failed1 IS NOT INITIAL.
*      out->write( it_failed1 ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.

**********************************************************************

**2->.....| { AUTO FILL WITH FIELDS_TAB } |.....**

*    MODIFY ENTITY zdr_i_travel_m
*    CREATE AUTO FILL CID WITH VALUE #(
*        ( %data-BeginDate = '20251216'
*          %control-BeginDate = if_abap_behv=>mk-on ) )
*
*
*    FAILED FINAL(it_failed)
*    MAPPED FINAL(it_mapped)
*    REPORTED FINAL(it_result).
*
*    IF it_failed IS NOT INITIAL.
*      out->write( it_failed ).
*    ELSE.
*      COMMIT ENTITIES.
*    ENDIF.

***************************************************************************

**3->.....| { [ AUTO FILL CID ] FIELDS (COMP1 COMP2 ......) WITH FIELDS_TAB }.....**

*    MODIFY ENTITIES OF zdr_i_travel_m
*    ENTITY zdr_i_travel_m
*    UPDATE FIELDS ( BeginDate )
*    WITH VALUE #( ( %key-TravelId = '0000005002'
*                    BeginDate = '20251225' ) )
*    ENTITY zdr_i_travel_m
*    DELETE FROM VALUE #( ( TravelId = '0000005002' ) ) .
*    COMMIT ENTITIES.
**********************************************************************

**4->.....| { [ AUTO FILL CID ] SET FIELDS  WITH FIELDS_TAB }.....**

    MODIFY ENTITY zdr_i_travel_m
    UPDATE SET FIELDS WITH VALUE #( ( %key-TravelId = '0000005003'
                                      BeginDate = '20260101' ) ).
    COMMIT ENTITIES.

  ENDMETHOD.
ENDCLASS.
