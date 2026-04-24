@EndUserText.label: 'Table For Wtax Type And Wtax Code Single'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@ObjectModel.semanticKey: [ 'SingletonID' ]
@UI: {
  headerInfo: {
    typeName: 'TableForWtaxTypeAll'
  }
}
define root view entity ZI_TableForWtaxTypeAnd_S
  as select from I_Language
    left outer join ZWT_TY_A_WTA_TAB on 0 = 0
  association [0..*] to I_ABAPTransportRequestText as _ABAPTransportRequestText on $projection.TransportRequestID = _ABAPTransportRequestText.TransportRequestID
  composition [0..*] of ZI_TableForWtaxTypeAnd as _TableForWtaxTypeAnd
{
  @UI.facet: [ {
    id: 'ZI_TableForWtaxTypeAnd', 
    purpose: #STANDARD, 
    type: #LINEITEM_REFERENCE, 
    label: 'Table For Wtax Type And Wtax Code', 
    position: 1 , 
    targetElement: '_TableForWtaxTypeAnd'
  } ]
  @UI.lineItem: [ {
    position: 1 
  } ]
  key 1 as SingletonID,
  _TableForWtaxTypeAnd,
  @UI.hidden: true
  max( ZWT_TY_A_WTA_TAB.LASTCHANGEDAT ) as LastChangedAtMax,
  @ObjectModel.text.association: '_ABAPTransportRequestText'
  @UI.identification: [ {
    position: 2 , 
    type: #WITH_INTENT_BASED_NAVIGATION, 
    semanticObjectAction: 'manage'
  } ]
  @Consumption.semanticObject: 'CustomizingTransport'
  cast( '' as SXCO_TRANSPORT) as TransportRequestID,
  _ABAPTransportRequestText
  
}
where I_Language.Language = $session.system_language
