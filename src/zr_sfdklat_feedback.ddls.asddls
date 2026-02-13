@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Composite - Feedback'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_SFDKLAT_FEEDBACK
  as select from ZI_SFDKLAT_001
  association [1..1] to ZI_SFDKLA_USERS as _Users on $projection.CreatedBy = _Users.BusinessName
{
  key FeedbackId,
      FeedbackText,
      Sentiment,
      Score,
      CreatedAt,
      CreatedBy,
      _Users.UserName,
      LastChangedAt,

      _Users
}
