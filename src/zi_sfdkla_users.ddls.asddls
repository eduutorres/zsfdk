@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Basic - Feedback Users'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_SFDKLA_USERS
  as select from usr21
  association [1..1] to adrp as _UserAdress on $projection.UserAdressId = _UserAdress.persnumber
{
  key bname      as BusinessName,
      persnumber as UserAdressId,
      _UserAdress.name_first as UserName,
      
      _UserAdress
}
