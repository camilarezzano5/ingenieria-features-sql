# Ingeniería de Features con SQL Analítico Avanzado

## 1. Descripción del proyecto

Este proyecto consiste en desarrollar un proceso de ingeniería de características (*Feature Engineering*) utilizando SQL analítico avanzado sobre un escenario de comercio electrónico (E-commerce).

El objetivo es transformar datos de comportamiento de clientes en un conjunto de variables (*Features*) que puedan utilizarse como entrada para futuros modelos de Machine Learning orientados a la predicción del abandono de clientes (*Churn*).

Para el desarrollo se utilizó DuckDB como motor de consultas SQL y Python con Pandas en Google Colab.

## 2. Objetivos

- Preparar datos de clientes y compras mediante consultas SQL.
- Calcular métricas de comportamiento de los usuarios.
- Aplicar funciones de ventana para analizar tendencias de compra.
- Gestionar valores nulos y clientes sin actividad.
- Generar un dataset estructurado para futuros modelos predictivos.

## 3. Estructura de los datos

Se crearon tres tablas relacionadas:

- **clientes:** contiene información de los usuarios, identificador, nombre, email y fecha de registro.
- **pedidos:** contiene el identificador del pedido, cliente, fecha y estado de la compra.
- **detalle_pedidos:** contiene los productos comprados, cantidades y precios.

La relación entre las tablas permite calcular el gasto de cada pedido y consolidar las métricas por cliente.

## 4. Ingeniería de Features

La consulta principal se encuentra en el archivo `features_churn.sql`.

Se generaron cuatro variables principales:

### 4.1 Recency

Representa la cantidad de días transcurridos desde la última compra de cada cliente.

Se calcula mediante la función `DATE_DIFF`, utilizando la fecha de referencia 15/12/2026.

Es útil para identificar clientes que llevan períodos prolongados sin realizar compras.

### 4.2 Frequency

Representa la cantidad de pedidos únicos realizados por cada cliente.

Se calcula mediante `COUNT(DISTINCT id_pedido)`.

Permite medir la frecuencia de compra y reconocer patrones de actividad.

### 4.3 Monetary

Representa el gasto total acumulado por cliente.

Se calcula multiplicando la cantidad de productos por su precio y sumando los importes de todos los pedidos completados.

Se utiliza `SUM()` y `COALESCE()` para controlar los valores nulos.

Esta variable permite identificar el valor económico de cada cliente.

### 4.4 Trend

Representa la diferencia entre el gasto del último mes con actividad y el promedio histórico mensual del cliente.

Se calcula utilizando funciones de ventana y agregaciones:

- `LAG()`: permite obtener el gasto del mes anterior.
- `AVG() OVER (PARTITION BY)`: calcula el promedio histórico de gasto por cliente.
- `RANK()`: identifica el último mes registrado para cada cliente.

Un valor negativo indica que el gasto del último mes fue inferior al promedio histórico.

Un valor positivo indica que el gasto fue superior al promedio histórico.

Esta variable permite identificar posibles cambios en el comportamiento de compra.

## 5. Funciones SQL utilizadas

Durante el desarrollo se aplicaron las siguientes funciones:

- `SUM()`: calcula el gasto total.
- `COUNT(DISTINCT)`: cuenta pedidos únicos.
- `MAX()`: identifica la última fecha de compra.
- `DATE_DIFF()`: calcula los días transcurridos entre fechas.
- `DATE_TRUNC()`: agrupa las compras por mes.
- `COALESCE()`: reemplaza valores nulos en las agregaciones.
- `LAG()`: compara valores entre períodos consecutivos.
- `AVG() OVER()`: calcula promedios mediante funciones de ventana.
- `RANK()`: ordena los períodos de actividad de cada cliente.
- `PARTITION BY`: separa los cálculos por cliente.

También se utilizaron expresiones `WITH` (CTE) para organizar la consulta en diferentes etapas y facilitar su lectura.

## 6. Manejo de valores nulos

Se utilizó `LEFT JOIN` para conservar todos los clientes, incluso aquellos que no realizaron compras.

Se aplicó `COALESCE()` para establecer valores cero en las métricas de agregación cuando no existen compras.

Para Recency se conservó el valor `NULL` cuando el cliente no registra ninguna compra, evitando interpretar incorrectamente que realizó una compra reciente.

## 7. Relación con Machine Learning y Churn

Las variables generadas permiten analizar diferentes dimensiones del comportamiento de los clientes.

- Recency permite detectar períodos prolongados de inactividad.
- Frequency permite medir la recurrencia de compra.
- Monetary permite evaluar el valor económico del cliente.
- Trend permite identificar disminuciones o aumentos en el gasto.

La combinación de estas características puede utilizarse para construir futuros modelos de Machine Learning que permitan identificar clientes con mayor probabilidad de abandono.

Este proyecto prepara las variables predictivas, pero no construye todavía una etiqueta de Churn ni entrena un modelo.

## 8. Tecnologías utilizadas

- Python.
- DuckDB.
- Pandas.
- SQL.
- Google Colab.
- GitHub.

## 9. Configuración del entorno

El proyecto fue desarrollado utilizando Google Colab, sin necesidad de instalar un motor de base de datos localmente.

Para configurar el entorno se instalaron las siguientes librerías:

```python
!pip install duckdb pandas
```

Se utilizó DuckDB como motor SQL analítico y Pandas para la visualización y manipulación de los resultados.

La base de datos se creó desde Python mediante una conexión a DuckDB y se organizaron los datos en tres tablas relacionadas: clientes, pedidos y detalle_pedidos.

Las consultas SQL se ejecutaron directamente desde Google Colab utilizando DuckDB.

## 10. Ejecución del proyecto

1. Abrir Google Colab.
2. Instalar DuckDB y Pandas.
3. Crear las tablas de clientes, pedidos y detalle de pedidos.
4. Insertar los datos de prueba.
5. Ejecutar el script `features_churn.sql` en DuckDB.
6. Visualizar el resultado mediante Pandas.

## 11. Resultado final

Se obtuvo un dataset de características por cliente que contiene:

- Identificador del cliente.
- Nombre.
- Recency.
- Frequency.
- Monetary.
- Trend.
- Fecha de última compra.

El resultado permite consolidar información transaccional en variables analíticas estructuradas, preparadas para su utilización en futuros procesos de análisis y predicción de abandono de clientes.

---

**Proyecto: Pre-entrega de Ingeniería de Features con SQL Analítico Avanzado.**


