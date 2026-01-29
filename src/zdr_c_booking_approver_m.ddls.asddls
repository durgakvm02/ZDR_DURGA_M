@Search.searchable: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVER PROJECTION BOOKING'
@Metadata.ignorePropagatedAnnotations: true
@UI.headerInfo: {
  typeName: 'Booking',
  typeNamePlural: 'Bookings',
  title: {
    type: #STANDARD,
    value: 'BookingId'
  }
}

define view entity ZDR_C_BOOKING_APPROVER_M
  as projection on ZDR_I_BOOKING_M
{
      @UI.facet: [
              {
                id: 'Travel',
                purpose: #STANDARD,
                position: 10,
                label: 'Travel',
                type: #IDENTIFICATION_REFERENCE
              } ]
      @Search.defaultSearchElement: true
  key TravelId,
      @UI.lineItem: [{ position: 20, importance: #HIGH }]
      @UI.identification: [{ position: 20 }]
      @Search.defaultSearchElement: true
  key BookingId,
      @UI.lineItem: [{ position: 30, importance: #HIGH }]
      @UI.identification: [{ position: 30 }]
      BookingDate,
      @UI.lineItem: [{ position: 40, importance: #HIGH }]
      @UI.identification: [{ position: 40 }]
      @UI.selectionField: [{ position: 40 }]
      @ObjectModel.text.element: ['CustomerName']
      @Search.defaultSearchElement: true
      CustomerId,
      _Customer.LastName         as CustomerName,
      @UI.lineItem: [{ position: 50, importance: #HIGH }]
      @UI.identification: [{ position: 50 }]
      @ObjectModel.text.element: ['CarrierName']
      CarrierId,
      _CARRIER.Name              as CarrierName,
      @UI.lineItem: [{ position: 60, importance: #HIGH }]
      @UI.identification: [{ position: 60 }]
      ConnectionId,
      @UI.lineItem: [{ position: 70, importance: #HIGH }]
      @UI.identification: [{ position: 70 }]
      FlightDate,
      @UI.lineItem: [{ position: 80, importance: #HIGH }]
      @UI.identification: [{ position: 80 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      FlightPrice,
      CurrencyCode,
      @UI: { lineItem: [{ position: 90, importance: #HIGH }],
       identification: [{ position: 90 , label : 'Status' }],
       textArrangement: #TEXT_ONLY }
      @Consumption.valueHelpDefinition: [{
        entity: { name: '/DMO/I_Overall_status_vh', element: 'OverallStatus' }
      }]
      @ObjectModel.text.element: ['BookingStatusText']
      BookingStatus,
      @UI.hidden: true
      _BOOKING_STATUS._Text.Text as BookingStatusText : localized,
      @UI.hidden: true
      LastChangedAt,
      /* Associations */
      _bookingsuppl,
      _BOOKING_STATUS,
      _CARRIER,
      _CONNECTION,
      _Customer,
      _travel : redirected to parent ZDR_C_TRAVEL_APPROVER_M
}
