@EndUserText.label: 'eACM - Status Value Help'
@ObjectModel.resultSet.sizeCategory: #XS
define view entity /EACM/I_COMPANY_STATUS_VH
  as select from /eacm/agent
{
      @EndUserText.label: 'Status'
      @ObjectModel.text.element: ['StatusText']
  key status as Status,

      @EndUserText.label: 'Description'
      @Semantics.text: true
      case status
        when 'A' then 'Active'
        when 'S' then 'Suspended'
        when 'I' then 'Inactive'
        else status
      end    as StatusText
}
where status is not initial
group by status
