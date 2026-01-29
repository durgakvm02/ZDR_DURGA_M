@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOOKING SUPPLEMENT PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZDR_C_BOOKSUPPL_M
  as projection on ZDR_I_BOOKSUPPL_M
{
  key TravelId,
  key BookingId,
  key BookingSupplementId,
      @Semantics.amount.currencyCode: 'currencycode'
      Price,
      CurrencyCode,
      LastChangedAt,
      /* Associations */
      _booking : redirected to parent ZDR_C_BOOKING_M,
      _Supplement,
      _Supplementtext,
      _travel : redirected to ZDR_C_TRAVEL_M
      
      
}
