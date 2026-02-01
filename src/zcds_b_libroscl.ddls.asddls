@AbapCatalog.sqlViewName: 'ZV_CLIENTESL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista Clientes Libros'
@Metadata.ignorePropagatedAnnotations: true
define view zcds_b_libroscl as select from ztb_clnts_lib_jl
{
    key id_cliente as IdCliente,
    key id_libro as IdLibro
}
