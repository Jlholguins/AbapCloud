@AbapCatalog.sqlViewName: 'ZV_CRASL'
@AbapCatalog.compiler.compareFilter: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cars'
@Metadata.ignorePropagatedAnnotations: true
define view zcds_b_cars
  as select from ztb_rent_carros
{
  key matricula    as Matricula,
      marca        as Marca,
      modelo       as Modelo,
      color        as Color,
      motor        as Motor,
      potencia     as Potencia,
      und_potencia as UndPotencia,
      combustible  as Combustible,
      consumo      as Consumo,
      fecha_fabr   as FechaFabr,
      puertas      as Puertas,
      precio       as Precio,
      moneda       as Moneda,
      alquilado    as Alquilado,
      alq_desde    as AlqDesde,
      alq_hasta    as AlqHasta
}
