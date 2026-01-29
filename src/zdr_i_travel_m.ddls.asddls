@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TRAVEL ROOT ENTITY'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZDR_I_TRAVEL_M
  as select from zdr_travel_m
  composition [0..*] of ZDR_I_BOOKING_M          as _Booking
  association [0..1] to /DMO/I_Agency            as _Agency   on $projection.AgencyId = _Agency.AgencyID
  association [0..1] to /DMO/I_Customer          as _Customer on $projection.CustomerId = _Customer.CustomerID
  association [1..1] to I_Currency               as _Currency on $projection.CurrencyCode = _Currency.Currency
  association [1..1] to /DMO/I_Overall_Status_VH as _Status   on $projection.OverallStatus = _Status.OverallStatus
{
  key travel_id      as TravelId,
      agency_id      as AgencyId,
      customer_id    as CustomerId,
      begin_date     as BeginDate,
      end_date       as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee    as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price    as TotalPrice,
      currency_code  as CurrencyCode,
      description    as Description,
      overall_status as OverallStatus,
      @Semantics.user.createdBy: true
      created_by     as CreatedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      created_at     as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      last_change_by as LastChangeBy,
      //The Persistent Field Last_Change_At plays a Special Role As a Field Tag
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      last_change_at as LastChangeAt,
      _Booking,
      _Agency,
      _Customer,
      _Currency,
      _Status
}
