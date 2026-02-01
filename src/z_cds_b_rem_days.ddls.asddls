@AbapCatalog.sqlViewName: 'ZV_REM_DAYSL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Remaining days'
@Metadata.ignorePropagatedAnnotations: true
define view Z_cds_b_rem_days
  as select from ztb_rent_carros
{
  key matricula as Maricula,
      marca     as Marca,
      case
      when alq_hasta <> ''
      then
      dats_days_between( cast( $session.system_date as abap.dats ) , alq_hasta )
      end       as Dias
}
