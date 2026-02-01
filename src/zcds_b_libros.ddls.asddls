@AbapCatalog.sqlViewName: 'ZV_LIBROS_J'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de Libros'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view zcds_b_libros as select from ztb_libros_jl as Books
  association [0..*] to zcds_b_libroscl        as _Cliente      on Books.id_libro = _Cliente.IdLibro
{
    key id_libro as IdLibro,
    key bi_categ as BiCateg,
    titulo as Titulo,
    autor as Autor,
    editorial as Editorial,
    idioma as Idioma,
    paginas as Paginas,
    precio as Precio,
    moneda as Moneda,
    formato as Formato,
    url as Url,
    _Cliente
}
