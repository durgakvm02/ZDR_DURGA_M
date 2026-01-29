@Search.searchable: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'APPROVER PROJECTION TRAVEL'
@Metadata.ignorePropagatedAnnotations: true

@UI.headerInfo: {
  typeName: 'Travel',
  typeNamePlural: 'Travels',
  title: {
    type: #STANDARD,
    value: 'TravelId'
  }
}

define root view entity ZDR_C_TRAVEL_APPROVER_M
  provider contract transactional_query
  as projection on ZDR_I_TRAVEL_M
{
      @UI.facet: [
        {
          id: 'Travel',
          purpose: #STANDARD,
          position: 10,
          label: 'Travel',
          type: #IDENTIFICATION_REFERENCE
        },
        {
          id: 'Booking',
          purpose: #STANDARD,
          position: 20,
          label: 'Booking',
          type: #LINEITEM_REFERENCE,
          targetElement: '_Booking'
        }
      ]

      @UI: {
        lineItem: [{ position: 10, importance: #HIGH }],
        identification: [{ position: 10 }]
      }
      @Search.defaultSearchElement: true
  key TravelId,

      @UI.lineItem: [{ position: 20, importance: #HIGH }]
      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: '/DMO/I_AGENCY', element: 'AgencyID' }
      }]
      @ObjectModel.text.element: ['AgencyName']
      @Search.defaultSearchElement: true
      AgencyId,
      _Agency.Name       as AgencyName,

      @UI.lineItem: [{ position: 30, importance: #HIGH }]
      @UI.identification: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
      @Consumption.valueHelpDefinition: [{
        entity: { name: '/DMO/I_CUSTOMER', element: 'CustomerID' }
      }]
      @ObjectModel.text.element: ['CustomerName']
      @Search.defaultSearchElement: true
      CustomerId,
      _Customer.LastName as CustomerName,

      @UI.identification: [{ position: 40 }]
      BeginDate,

      @UI.identification: [{ position: 41 }]
      EndDate,

      @UI.lineItem: [{ position: 42, importance: #MEDIUM }]
      @UI.identification: [{ position: 42 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      BookingFee,

      @UI.lineItem: [{ position: 43, importance: #MEDIUM }]
      @UI.identification: [{ position: 43 }]
      @Semantics.amount.currencyCode: 'CurrencyCode'
      TotalPrice,

      @Consumption.valueHelpDefinition: [{
        entity: { name: 'I_Currency', element: 'Currency' }
      }]
      CurrencyCode,

      @UI.lineItem: [{ position: 45, importance: #MEDIUM }]
      @UI.identification: [{ position: 45 }]
      Description,

      @UI: {
        lineItem: [
          { position: 15, importance: #HIGH },
          { type: #FOR_ACTION, dataAction: 'acceptTravel', label: 'AcceptTravel' },
          { type: #FOR_ACTION, dataAction: 'rejectTravel', label: 'RejectTravel' }
        ],
        identification: [
          { position: 43 },
          { type: #FOR_ACTION, dataAction: 'acceptravel', label: 'AcceptTravel' },
          { type: #FOR_ACTION, dataAction: 'rejectTravel', label: 'RejectTravel' }
        ],
        selectionField: [{ position: 50 }],
        textArrangement: #TEXT_ONLY
      }
      @EndUserText.label: 'OverallStatus'
      @Consumption.valueHelpDefinition: [{
        entity: { name: '/DMO/I_Overall_status_vh', element: 'OverallStatus' }
      }]
      @ObjectModel.text.element: ['OverallStatusText']
      OverallStatus,

      @UI.hidden: true
      _Status._Text.Text as OverallStatusText : localized,

      @UI.hidden: true
      CreatedBy,

      @UI.hidden: true
      CreatedAt,

      @UI.hidden: true
      LastChangeBy,

      @UI.hidden: true
      LastChangeAt,

      /* Associations */
      _Agency,
      _Booking : redirected to composition child ZDR_C_BOOKING_APPROVER_M,
      _Currency,
      _Customer,
      _Status
}
