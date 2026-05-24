# Proyecto Monedas App

Proyecto móvil desarrollado con Flutter y conectado a una API REST construida con Spring Boot y PostgreSQL.

## Tecnologías utilizadas

- Flutter
- Dart
- Spring Boot
- Java
- PostgreSQL
- Postman
- API REST

## Estructura del proyecto

- `apiMonedas`: Backend desarrollado con Spring Boot.
- `monedas_app`: Aplicación móvil desarrollada en Flutter.

## Funcionalidades

- Login de usuario.
- Listado de monedas.
- Consulta de valores de moneda por período.
- Consumo de servicios REST desde Flutter.
- Pruebas de endpoints en Postman.

## Endpoints probados

### Login

GET /api/usuarios/validar/admin/1234

### Listar monedas

GET /api/monedas/listar

### Listar por período

POST /api/monedas/listarporperiodo

Body:

```json
{
  "idMoneda": 35,
  "desde": "2010-01-01",
  "hasta": "2010-01-20"
}