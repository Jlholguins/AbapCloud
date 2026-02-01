@AbapCatalog.sqlViewName: 'ZV_DET_CUSTL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detail Customers'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view zcds_b_dte_customers
  as select from ztb_rent_cliente
{
  key doc_id    as DocId,
  key matricula as Matricula,
      nombres   as Nombres,
      apellidos as Apellidos,
      email     as Correo,
      cnt_type  as TipoContrata
}
