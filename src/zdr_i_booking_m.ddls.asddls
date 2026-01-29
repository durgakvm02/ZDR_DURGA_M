@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOOKING INTERFACE VIEW MANAGED'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZDR_I_BOOKING_M
  as select from zdr_booking_m
  association to parent ZDR_I_TRAVEL_M as _travel
  on $projection.TravelId = _travel.TravelId
  composition[0..*] of ZDR_I_BOOKSUPPL_M as _bookingsuppl
  association [1..1] to /DMO/I_Carrier           as _CARRIER        on $projection.CarrierId = _CARRIER.AirlineID
  association [1..1] to /DMO/I_Customer          as _Customer       on $projection.CustomerId = _Customer.CustomerID
  association [1..1] to /DMO/I_Connection        as _CONNECTION     on $projection.ConnectionId = _CONNECTION.ConnectionID
  association [1..1] to /DMO/I_Booking_Status_VH as _BOOKING_STATUS on $projection.BookingStatus = _BOOKING_STATUS.BookingStatus
{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      customer_id     as CustomerId,
      carrier_id      as CarrierId,
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
      booking_status  as BookingStatus,
      //The Persistent Field Last_Change_At plays a Special Role As a Field Tag
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_changed_at as LastChangedAt,
      _bookingsuppl,
      _travel,
      _CARRIER,
      _Customer,
      _CONNECTION,
      _BOOKING_STATUS

}
