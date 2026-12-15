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


