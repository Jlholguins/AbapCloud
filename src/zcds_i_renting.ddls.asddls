@AbapCatalog.sqlViewName: 'ZV_RENTINGL'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Renting'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view zcds_i_renting
  as select from zcds_b_cars as Cars
  association [1] to Z_cds_b_rem_days     as _RemDays     on Cars.Matricula = _RemDays.Maricula
  association [0..*] to zcds_b_brands        as _Brands      on Cars.Marca = _Brands.Marca
  association [0..*] to zcds_b_dte_customers as _DetCustomes on Cars.Matricula = _DetCustomes.Matricula
{
  key Matricula,
      Marca,
      Modelo,
      Color,
      Motor,
      Potencia,
      UndPotencia,
      Combustible,
      Consumo,
      FechaFabr,
      Puertas,
      Precio,
      Moneda,
      Alquilado,
      AlqDesde,
      AlqHasta,
      case
          when _RemDays.Dias <= 0 then 0
          when  _RemDays.Dias between 1 and 30 then 1
          when   _RemDays.Dias between 31 and 100 then 2
          when  _RemDays.Dias > 100 then 3
          else 0
      end as TiempoRestante,
      '' as Estado,
      _Brands.Url,
      _DetCustomes
}
