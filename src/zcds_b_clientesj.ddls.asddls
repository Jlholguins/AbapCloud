@AbapCatalog.sqlViewName: 'ZV_CLIENTESJ'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de Cleintes'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view zcds_b_clientesj as select from ztb_clientes_jl
{
    key id_cliente as IdCliente,
    key tipo_acceso as TipoAcceso,
    nombre as Nombre,
    apellidos as Apellidos,
    email as Email,
    url as Url
}
