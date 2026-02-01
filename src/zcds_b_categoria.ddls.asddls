@AbapCatalog.sqlViewName: 'ZV_CATEGORIASJ'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de Categorias'
@Metadata.ignorePropagatedAnnotations: true
define view zcds_b_categoria as select from ztb_acc_categ
{
    key bi_categ as BiCateg,
    key tipo_acceso as TipoAcceso
}
