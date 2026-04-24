@EndUserText.label: 'Table For Wtax Type And Wtax Code'
@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
define view entity ZI_TableForWtaxTypeAnd
  as select from zwt_ty_a_wta_tab
  association to parent ZI_TableForWtaxTypeAnd_S as _TableForWtaxTypeAll on $projection.SingletonID = _TableForWtaxTypeAll.SingletonID
{
  key withholding_tax_type as WithholdingTaxType,
  key wtax_type_name as WtaxTypeName,
  key withholding_tax_code as WithholdingTaxCode,
  wtax_code_name as WtaxCodeName,
  @Semantics.user.createdBy: true
  localcreatedby as Localcreatedby,
  @Semantics.systemDateTime.createdAt: true
  localcreatedat as Localcreatedat,
  @Semantics.user.localInstanceLastChangedBy: true
  @Consumption.hidden: true
  locallastchangedby as Locallastchangedby,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  @Consumption.hidden: true
  locallastchangedat as Locallastchangedat,
  @Semantics.systemDateTime.lastChangedAt: true
  lastchangedat as Lastchangedat,
  @Consumption.hidden: true
  1 as SingletonID,
  _TableForWtaxTypeAll
  
}
