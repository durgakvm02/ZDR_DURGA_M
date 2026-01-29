CLASS zdr_DATA_GENERATOR DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.

CLASS zdr_DATA_GENERATOR IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " --- Delete existing entries in custom tables ---
    DELETE FROM zdr_travel_m.
    DELETE FROM zdr_booking_m.
    DELETE FROM zdr_booksuppl_m.
    COMMIT WORK.

    " --- Select Travel Data ---
    DATA: lt_travel TYPE TABLE OF /dmo/travel_m,
          ls_travel TYPE /dmo/travel_m.

    SELECT * FROM /dmo/travel_m INTO TABLE @lt_travel.

    " --- Insert Travel Data ---
    LOOP AT lt_travel INTO DATA(ls_travel_row).
      INSERT zdr_travel_m FROM @ls_travel_row.
    ENDLOOP.
    COMMIT WORK.

    " --- Select Booking Data ---
    DATA: lt_booking TYPE TABLE OF /dmo/booking_m.

    SELECT * FROM /dmo/booking_m INTO TABLE @lt_booking.

    " --- Insert Booking Data ---
    LOOP AT lt_booking INTO DATA(ls_bkg).
      " Insert only if related travel exists
      READ TABLE lt_travel INTO ls_travel WITH KEY travel_id = ls_bkg-travel_id.
      IF sy-subrc = 0.
        INSERT zdr_booking_m FROM @ls_bkg.
      ENDIF.
    ENDLOOP.
    COMMIT WORK.

    " --- Select Book Supplement Data ---
    DATA: lt_booksuppl TYPE TABLE OF /dmo/booksuppl_m.

    SELECT * FROM /dmo/booksuppl_m INTO TABLE @lt_booksuppl.

    " --- Insert Book Supplement Data ---
    LOOP AT lt_booksuppl INTO DATA(ls_bsuppl).
      " Insert only if related travel exists
      READ TABLE lt_travel INTO ls_travel WITH KEY travel_id = ls_bsuppl-travel_id.
      IF sy-subrc = 0.
        INSERT zdr_booksuppl_m FROM @ls_bsuppl.
      ENDIF.
    ENDLOOP.
    COMMIT WORK.

    " --- Output inserted row counts ---
    out->write( |Travel inserted: { lines( lt_travel ) }| ).
    out->write( |Booking inserted: { lines( lt_booking ) }| ).
    out->write( |BookSuppl inserted: { lines( lt_booksuppl ) }| ).

  ENDMETHOD.

ENDCLASS.

