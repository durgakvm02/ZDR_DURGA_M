@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOOKING SUPPL INTERFACE VIEW MANAGED'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZDR_I_BOOKSUPPL_M
  as select from zdr_booksuppl_m
  association        to parent ZDR_I_BOOKING_M as _booking        on  $projection.TravelId  = _booking.TravelId
                                                                  and $projection.BookingId = _booking.BookingId
  association [1..1] to ZDR_I_TRAVEL_M         as _travel         on  $projection.TravelId = _travel.TravelId
  association [1..1] to /DMO/I_Supplement      as _Supplement     on  $projection.BookingSupplementId = _Supplement.SupplementID
  association [1..*] to /DMO/I_SupplementText  as _Supplementtext on  $projection.BookingSupplementId = _Supplementtext.SupplementID
{
  key travel_id             as TravelId,
  key booking_id            as BookingId,
  key booking_supplement_id as BookingSupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                 as Price,
      currency_code         as CurrencyCode,
      //The Persistent Field Last_Change_At plays a Special Role As a Field Tag
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at       as LastChangedAt,
      _travel,
      _booking,
      _Supplement,
      _Supplementtext
}
