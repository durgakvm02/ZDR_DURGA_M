@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TRAVEL PROJECTION VIEW'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZDR_C_TRAVEL_M
  provider contract transactional_query
  as projection on ZDR_I_TRAVEL_M
{
  key TravelId,
      @ObjectModel.text.element: [ 'AgencyName' ]
      AgencyId,
      _Agency.Name       as AgencyName,
      @ObjectModel.text.element: [ 'CustomerName' ]
      CustomerId,
      _Customer.LastName as CustomerName,
      BeginDate,
      EndDate,
      @Semantics.amount.currencyCode: 'currencycode'
      BookingFee,
      @Semantics.amount.currencyCode: 'currencycode'
      TotalPrice,
      CurrencyCode,
      Description,
      @ObjectModel.text.element: [ 'Overallstatustext' ]
      OverallStatus,
      _Status._Text.Text as Overallstatustext : localized,
      CreatedBy,
      CreatedAt,
      LastChangeBy,
      LastChangeAt,
      /* Associations */
      _Agency,
      _Booking : redirected to composition child ZDR_C_BOOKING_M, 
      _Currency,
      _Customer,
      _Status
}
