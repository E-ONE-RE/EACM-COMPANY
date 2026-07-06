@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'eACM - Company (Interface)'
define root view entity /EACM/I_COMPANY
  as select from /eacm/company
{
      @EndUserText.label: 'Company ID'
  key company_id          as CompanyID,

      @EndUserText.label: 'SAP Company Code'
      sap_bukrs            as SapCompanyCode,

      @EndUserText.label: 'Company Name'
      name                 as Name,

      @EndUserText.label: 'Name 2'
      name2                as Name2,

      @EndUserText.label: 'VAT Number'
      vat_number           as VatNumber,

      @EndUserText.label: 'Tax Number'
      tax_number           as TaxNumber,

      @EndUserText.label: 'Country'
      @Consumption.valueHelpDefinition: [{ entity: {name: 'I_Country', element: 'Country' }, useForValidation: true }]
      country              as Country,

      @EndUserText.label: 'City'
      city                 as City,

      @EndUserText.label: 'Street'
      street               as Street,

      @EndUserText.label: 'Postal Code'
      postal_code          as PostalCode,

      @EndUserText.label: 'Sales Organization'
      sales_org            as SalesOrg,

      @EndUserText.label: 'Currency'
      currency             as Currency,

      @EndUserText.label: 'Status'
      @Consumption.valueHelpDefinition: [{ entity: { name: '/EACM/I_COMPANY_STATUS_VH', element: 'Status' } }]
      status               as Status,

      case status
        when 'A' then 3
        when 'I' then 1
        else 0
      end                  as StatusCriticality,

      @EndUserText.label: 'Created By'
      @Semantics.user.createdBy: true
      created_by           as CreatedBy,

      @EndUserText.label: 'Created At'
      @Semantics.systemDateTime.createdAt: true
      created_at           as CreatedAt,

      @EndUserText.label: 'Changed By'
      @Semantics.user.lastChangedBy: true
      changed_by           as ChangedBy,

      @EndUserText.label: 'Changed At'
      @Semantics.systemDateTime.lastChangedAt: true
      changed_at           as ChangedAt,

      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
