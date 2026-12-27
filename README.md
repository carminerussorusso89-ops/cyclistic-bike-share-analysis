# 🚲 Estrategia de Conversión de Usuarios en Cyclistic

## 📌 1. Tarea Empresarial
**Objetivo:** Analizar los datos históricos de viajes de Cyclistic de los últimos 12 meses para identificar las diferencias de comportamiento entre los **miembros anuales** y los **ciclistas ocasionales**. Estos hallazgos respaldarán la nueva estrategia de marketing digital de Lily Moreno (Directora de Marketing) para convertir a los usuarios ocasionales en suscriptores anuales rentables.

---

## 📂 2. Fuentes de Datos
* **Origen:** Datos históricos públicos de viajes de bicicletas compartidas en Chicago proporcionados por *Motivate International Inc.* bajo licencia oficial.
* **Estructura:** 12 archivos CSV mensuales correspondientes al último año completo de operaciones.
* **Integridad y Privacidad (ROCCC):** Los datos son confiables, originales, completos, actuales y citados. Por políticas de privacidad, no contienen información personal ni datos de tarjetas de crédito, por lo que no es posible rastrear si un ciclista ocasional ha comprado múltiples pases.

---

## 🛠️ 3. Limpieza y Procesamiento de Datos (SQL)
Debido al gran volumen de registros (varios millones de filas anuales), se utilizó **SQL en Google BigQuery** para consolidar y limpiar los datos antes de visualizarlos en **Google Sheets**:
1. **Unión de tablas:** Se combinaron los 12 meses en una sola tabla maestra mediante `UNION ALL`.
2. **Limpieza:** Se eliminaron registros con fechas nulas, viajes de prueba internos y registros erróneos con duración menor o igual a 0 minutos o superior a 24 horas (1,440 minutos). Total de registros válidos analizados: **6.221.983**.
3. **Transformación:** Se crearon las columnas calculadas `duracion_minutos`, `dia_semana_num` y `mes`.

👉 *Puedes revisar todas las consultas utilizadas en el archivo `analisis_cyclistic.sql` [Ver código](./analisis_cyclistic.sql).*

---

## 📊 4. Resumen del Análisis y Visualizaciones

### Panorama General
* **Distribución de viajes:** Los miembros anuales representan el **64,8%** del total (**4.030.596**), mientras que los ciclistas ocasionales representan el **35,2%** (**2.191.387**).
* **Duración promedio:** Los ciclistas ocasionales realizan trayectos significativamente más largos (**17,37  min** en promedio) frente a los miembros anuales (**11,56 min**).

![Proporción de viajes](./grafico_total.png)
![Duración promedio global](./grafico_duracion_global.png)

### Patrón Semanal y Estacionalidad
* **Días de la semana:** Los miembros concentran sus viajes de lunes a viernes (uso laboral), mientras que los ciclistas ocasionales disparan su actividad los fines de semana (uso recreativo).
* **Estacionalidad:** Ambos grupos alcanzan su pico en los meses cálidos de verano (**Mayo**), con una caída pronunciada de los usuarios ocasionales durante el invierno.

![Viajes por día de la semana](./grafico_dias.png)
![Evolución mensual](./grafico_meses.png)
![Duración por meses](./grafico_duracion_meses.png)

---

## 💡 5. Tres Recomendaciones Principales
1. **Lanzar una Membresía Estacional o de Fin de Semana:** Crear un pase intermedio (ej. *Pase de Verano* o *Membresía Fin de Semana*) para captar a los ciclistas ocasionales que viajan principalmente sábados, domingos y en temporada cálida, reduciendo la barrera del pago anual completo.
2. **Notificaciones Digitales de Ahorro por Duración:** Implementar alertas en la app y correos electrónicos tras viajes largos (**>10,00 min**) mostrando al usuario ocasional cuánto dinero habría ahorrado con una suscripción anual.
3. **Publicidad Geolocalizada en Zonas de Ocio:** Activar campañas en redes sociales y colocar códigos QR promocionales los fines de semana en estaciones cercanas a parques y zonas turísticas de Chicago con un descuento de bienvenida para el primer año.
