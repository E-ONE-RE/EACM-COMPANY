@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'eACM - Company (Consumption)'
@Metadata.allowExtensions: true
define root view entity /EACM/C_COMPANY
  provider contract transactional_query
  as projection on /EACM/I_COMPANY
{
  key CompanyID,
      SapCompanyCode,
      Name,
      Name2,
      VatNumber,
      TaxNumber,
      Country,
      City,
      Street,
      PostalCode,
      SalesOrg,
      Currency,
      Status,
      StatusCriticality,
      CreatedBy,
      CreatedAt,
      ChangedBy,
      ChangedAt,
      LocalLastChangedAt
}
//dd
