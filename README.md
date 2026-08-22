# Segmentación de Clientes (RFM) — Python + SQL

## Contexto de negocio

Una empresa de **comercio electrónico internacional** con base operativa en el Reino Unido registra transacciones a lo largo de 13 meses, operando simultáneamente bajo dos modelos comerciales: **consumo masivo minorista (B2C)** y  **cuentas corporativas de alto volumen (B2B)** .

Con una base de clientes heterogénea y una marcada estacionalidad en el último trimestre del año, la compañía enfrenta el desafío de optimizar su presupuesto de marketing y retención. Tratar a todos los usuarios bajo una misma estrategia genérica genera ineficiencias: se desatienden cuentas clave de alto valor monetario y se pierde la ventana de oportunidad para reactivar a usuarios que muestran signos tempranos de abandono.

## Dataset

- **Fuente:** Online Retail II [www.kaggle.com/datasets/tunguz/online-retail-ii](https://www.kaggle.com/datasets/tunguz/online-retail-ii)
- **Contenido:** El dataset está compuesto por un total de 541910 registros y 8 columnas:
  * **Invoice**: Número de factura. Un número entero de 6 dígitos asignado de forma única a cada transacción. Si este código comienza con la letra 'c', indica una cancelación.
  * **StockCode**: Código del producto (artículo). Un número entero de 5 dígitos asignado de forma única a cada producto distinto.
  * **Description**: Nombre del producto (artículo).
  * **Quantity**: Las cantidades de cada producto (artículo) por transacción.
  * **InvoiceDate**: Fecha y hora de la factura. El día y la hora en que se generó una transacción.
  * **Price**: Precio unitario. Precio del producto por unidad en libras esterlinas (£).
  * **Customer ID**: Número de cliente. Un número entero de 5 dígitos asignado de forma única a cada cliente.
  * **Country**: Nombre del país. El nombre del país donde reside un cliente.

## Pregunta que responde

El análisis y la segmentación **RFM (Recency, Frequency, Monetary)** dan respuesta a los siguientes interrogantes estratégicos:

#### 1. **Segmentación y Concentración de Valor:**
   * ¿Cómo se distribuye la facturación entre los distintos perfiles de clientes y qué porcentaje representa el núcleo más valioso ( *Champions* ) sobre el total de ingresos?
   * ¿Qué peso tienen las cuentas mayoristas internacionales frente al volumen masivo del mercado doméstico?
#### 2. **Detección Temprana de Fuga ( *Churn Risk* ):**
   * ¿Qué proporción de la base de clientes se encuentra inactiva o en riesgo de abandono (*At Risk* /  *Lost* ) y cuál es el capital histórico comprometido en esos segmentos?
   * ¿Cuál es la ventana temporal crítica (días de recencia promedio) para desplegar campañas de reactivación antes de que un cliente se considere definitivamente perdido?
#### 3. **Planificación y Estacionalidad Comercial:**
   * ¿Cómo impacta la estacionalidad del cuarto trimestre (Q4) en el volumen de pedidos frente a la variación del ticket promedio por transacción?
   * ¿Qué acciones específicas deben priorizarse para cada segmento para maximizar el valor de vida del cliente ( *Customer Lifetime Value - CLV* )?

## Metodología del Análisis


#### 1.  **Carga y Exploración de Datos Inicial**: 
* Se cargó el conjunto de datos `online_retail_II.csv` y se realizó una inspección inicial de sus primeras filas y tipos de datos para entender su estructura.

#### 2.  **Limpieza y Preprocesamiento de Datos**:
* **Eliminación de Duplicados**: Se eliminaron filas duplicadas para asegurar la unicidad de las transacciones.
*   **Manejo de Transacciones Canceladas**: Se identificaron y eliminaron transacciones con facturas que comenzaban con 'C' (indicando cancelaciones) para trabajar solo con ventas válidas.
*   **Gestión de Valores Nulos**: Se trataron los valores nulos en la columna `Description` intentando rellenarlos con descripciones de `StockCode` existentes y, posteriormente, se eliminaron las filas restantes con descripciones nulas. Finalmente, se eliminaron las filas con `Customer ID` nulos ya que son esenciales para la segmentación.
*   **Conversión de Tipos de Datos**: La columna `InvoiceDate` se convirtió al tipo de dato `datetime` para facilitar análisis temporales.
*   **Filtrado de Cantidades y Precios**: Se eliminaron transacciones con `Quantity` no positiva y `Price` no positivo, ya que no representan ventas válidas.
*   **Manejo de Outliers**: Se eliminaron valores extremos de `Quantity` (mayores o iguales a 10000) para evitar distorsiones en los análisis.

#### 3.  **Cálculo de RFM (Recencia, Frecuencia, Valor Monetario)**:
*   Se calculó la **Recencia** (días desde la última compra), la **Frecuencia** (número de compras únicas) y el **Valor Monetario** (gasto total) para cada cliente.
*   Se asignaron **puntajes RFM** del 1 al 5 a cada métrica utilizando cuantiles, lo que permite una segmentación robusta.
*   Se combinaron estos puntajes para crear un `RFM_Segment` y un `RFM_Score` total.

#### 4.  **Segmentación de Clientes**: 
*   Los segmentos RFM se mapearon a categorías de clientes predefinidas como 'Champions', 'Loyal Customer', 'New Customers', 'At Risk' y 'Lost', basándose en patrones de comportamiento de compra.

#### 5.  **Consultas SQL para Agregación**: 
*   Se utilizaron consultas SQL sobre las tablas `transacciones` y `rfm` (almacenadas temporalmente en una base de datos SQLite) para obtener datos agregados como:
    *   Top 10 clientes por gasto total.
    *   Ventas mensuales y ticket medio.
    *   Ventas por país.
    *   Resumen de segmentos RFM.

#### 6.  **Visualización de Datos**: Se generaron diversas visualizaciones para interpretar los resultados:
    *   **Distribución de Segmentos RFM**: Gráficos de donas mostrando la proporción de clientes y de ingresos por cada segmento.
    *   **Análisis Geográfico**: Un gráfico de barras comparando las ventas totales y el ticket promedio por cliente entre el Reino Unido y otros países.
    *   **Tendencias Mensuales**: Gráficos de barras y líneas para visualizar la evolución de las ventas totales y el ticket medio a lo largo del tiempo.
    *   **Top Clientes**: Gráficos de barras mostrando el gasto total y la frecuencia de compra de los clientes con mayor valor.

<table style="width: 100%; table-layout: fixed; border-collapse: collapse;">
  <tr>
    <td colspan="2" style="width: 100%; padding: 5px;"><img src="img\distribucion_segmentos_rfm.png" alt="Distribución de Segmentos" style="width: 100%;"></td>
  </tr>
  <tr>
    <td colspan="2" style="width: 100%; padding: 5px;"><img src="img\analisis_mercado_uk_vs_intl.png" alt="Análisis Geográfico" style="width: 100%;"></td>
  </tr>
  <tr>
    <td colspan="2" style="width: 100%; padding: 5px;"><img src="img\evolucion_temporal_rfm.png" alt="Tendencias Mensuales" style="width: 100%;"></td>
  </tr>
  <tr>
    <td colspan="2" style="width: 100%; padding: 5px;"><img src="img\top10_clientes_rfm.png" alt="Top Clientes" style="width: 100%;"></td>
  </tr>

</table>

## Estructura del repo

```
├── notebook.ipynb          # análisis completo paso a paso
├── sql/
│   ├── 01_top_clientes.sql
│   ├── 02_ventas_por_mes.sql
│   ├── 03_ventas_por_pais.sql
│   └── 04_segmentos_rfm.sql
├── data/                    # dataset 
├── img/                     # gráficos exportados
└── README.md
```

## Insights principales

#### 1. Alta Concentración de Valor (Principio de Pareto Extremo)

* **Hallazgo:** El segmento **Champions** representa únicamente el **12.4%** de la base de clientes (536 usuarios), pero genera el **56.6%** de los ingresos totales (£4.88M), con un ticket promedio de £9,114.
* **Impacto en Negocio:** La salud financiera de la empresa depende de un grupo muy reducido.
* **Acción sugerida:** Implementar programas de fidelización VIP, atención de cuentas personalizada (Key Account Management) y canales de retención exclusivos para blindar a estos clientes ante la competencia.

#### 2. Capital Histórico Comprometido en Segmentos Inactivos

* **Hallazgo:** Los segmentos combinados **At Risk** y **Lost** concentran al **53.4%** de los clientes (2,312 usuarios) que históricamente aportaron **£2.03M** (23.6% de la facturación histórica).
* **Impacto en Negocio:** Existe una fuga crítica de valor. El segmento *At Risk* (recencia promedio de 96 días vs. 209 de  *Lost* ) representa la ventana prioritaria de intervención antes de convertirse en bajas definitivas.
* **Acción sugerida:** Desplegar campañas automatizadas de reactivación/win-back con descuentos segmentados o encuestas de satisfacción dirigidas específicamente a los usuarios *At Risk* para frenar el  *churn* .

#### 3. Fuerte Estacionalidad en Q4 y Estrategia de Adquisición

* **Hallazgo:** El volumen de facturación y compras se concentra marcadamente en el último trimestre (septiembre a noviembre), alcanzando su pico histórico en noviembre con **£1.15M** (un incremento del **136%** respecto al piso de febrero).
* **Impacto en Negocio:** La mayor tasa de adquisición de clientes y pedidos ocurre en la antesala de las fiestas de fin de año, pero el ticket medio tiende a estabilizarse.
* **Acción sugerida:** Planificar el stock y la capacidad operativa con 2 meses de anticipación (agosto/septiembre) e implementar estrategias de *cross-selling* / *up-selling* durante el pico de tráfico para maximizar el valor de vida del cliente ( *LTV* ) de los usuarios adquiridos en temporada alta.

## Herramientas

Python (pandas, matplotlib/seaborn), SQL (SQLite)

## Cómo correrlo

```bash
pip install -r requirements.txt
jupyter notebook notebook.ipynb
```
