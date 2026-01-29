@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOOKING PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZDR_C_BOOKING_M
  as projection on ZDR_I_BOOKING_M
{
  key TravelId,
  key BookingId,
      BookingDate,
      @ObjectModel.text.element: [ 'CustomerName' ]
      CustomerId,
      _Customer.LastName         as CustomerName,
      @ObjectModel.text.element: [ 'CarrierName' ]
      CarrierId,
      _CARRIER.Name              as CarrierName,
      ConnectionId,
      FlightDate,
      @Semantics.amount.currencyCode: 'currencycode'
      FlightPrice,
      CurrencyCode,
      BookingStatus,
      LastChangedAt,
      /* Associations */
      _bookingsuppl : redirected to composition child ZDR_C_BOOKSUPPL_M,
      @ObjectModel.text.element: [ 'BookingStatusText' ]
      _BOOKING_STATUS,
      _BOOKING_STATUS._Text.Text as BookingStatusText : localized,
      _CARRIER,
      _CONNECTION,
      _Customer,
      _travel       : redirected to parent ZDR_C_TRAVEL_M
}
