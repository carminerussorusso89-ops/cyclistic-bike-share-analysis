-- Unir y limpiar los 12 meses en una sola tabla

CREATE OR REPLACE TABLE `cyclistic-caso-practico.viajes_cyclistic.datos_limpios_anuales` AS
WITH todos_los_meses AS (
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.dic_2025`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.jen_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.feb_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.mar_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.apr_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.may_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.jun_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.jul_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.ago_2026`
  UNION ALL
  SELECT * FROM `cyclistic-caso-practico.viajes_cyclistic.sep_2026`
  UNION ALL
  SELECT * REPLACE(CAST(ride_id AS STRING) AS ride_id) FROM `cyclistic-caso-practico.viajes_cyclistic.oct_2026`
  UNION ALL
  SELECT * REPLACE(CAST(ride_id AS STRING) AS ride_id) FROM `cyclistic-caso-practico.viajes_cyclistic.nov_2026`
)
SELECT 
  ride_id,
  rideable_type,
  started_at,
  ended_at,
    -- Duración del viaje en minutos
  TIMESTAMP_DIFF(ended_at, started_at, MINUTE) AS duracion_minutos,
  -- Día de la semana (1 = Domingo, 7 = Sábado)
  EXTRACT(DAYOFWEEK FROM started_at) AS dia_semana_num,
  -- Mes del año (1 a 12)
  EXTRACT(MONTH FROM started_at) AS mes,
  -- Hora del día (0 a 23)
  EXTRACT(HOUR FROM started_at) AS hora_inicio,
  start_station_name,
  end_station_name,
  member_casual
FROM todos_los_meses
WHERE 
  -- Limpieza: quitar viajes nulos, negativos o mayores a 1 día (1440 min)
  started_at IS NOT NULL 
  AND ended_at IS NOT NULL
  AND TIMESTAMP_DIFF(ended_at, started_at, MINUTE) > 0
  AND TIMESTAMP_DIFF(ended_at, started_at, MINUTE) < 1440;

-- Comportamiento por día de la semana.
  
  SELECT 
  member_casual,
  dia_semana_num,
  COUNT(ride_id) AS total_viajes,
  ROUND(AVG(duracion_minutos), 2) AS promedio_minutos
FROM `cyclistic-caso-practico.viajes_cyclistic.datos_limpios_anuales`
GROUP BY member_casual, dia_semana_num
ORDER BY member_casual, dia_semana_num;

-- Tendencia mensual (estacionalidad)
  
SELECT 
  member_casual,
  mes,
  COUNT(ride_id) AS total_viajes,
  ROUND(AVG(duracion_minutos), 2) AS promedio_minutos
FROM `cyclistic-caso-practico.viajes_cyclistic.datos_limpios_anuales`
GROUP BY member_casual, mes
ORDER BY member_casual, mes;

-- Total de viajes y duración promedio por tipo de usuario

SELECT 
  member_casual,
  COUNT(ride_id) AS total_viajes,
  ROUND(AVG(duracion_minutos), 2) AS promedio_minutos,
  MAX(duracion_minutos) AS viaje_mas_largo
FROM `cyclistic-caso-practico.viajes_cyclistic.datos_limpios_anuales`
GROUP BY member_casual;
