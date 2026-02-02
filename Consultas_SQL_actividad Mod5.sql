
Todos los clientes con rut 12.345.678-9
SELECT * FROM mi_esquema."Clientes"
WHERE rut = '12.345.678-9';
"nombre","apellido","edad","rut","ciudad"
"Juan","Pérez",28,"12.345.678-9","Santiago"

Todos los clientes mayores de 25 años
SELECT * FROM mi_esquema."Clientes"
WHERE edad > 25;
"nombre","apellido","edad","rut","ciudad"
"Juan","Pérez",28,"12.345.678-9","Santiago"
"María","González",34,"9.876.543-2","Valparaíso"
"Carlos","Muñoz",41,"15.234.567-8","Concepción"
"Pedro","Contreras",30,"14.567.890-3","Antofagasta"
"Sara","Díaz",35,"15.555.234-3","Temuco"

Todos los clientes que no se llamen Mario
SELECT * FROM mi_esquema."Clientes"
WHERE nombre NOT ILIKE 'maría';
"nombre","apellido","edad","rut","ciudad"
"Juan","Pérez",28,"12.345.678-9","Santiago"
"Carlos","Muñoz",41,"15.234.567-8","Concepción"
"Ana","Rojas",22,"18.765.432-1","La Serena"
"Pedro","Contreras",30,"14.567.890-3","Antofagasta"
"Sara","Díaz",35,"15.555.234-3","Temuco"

Todos los clientes con rut empezado en 13
SELECT * FROM mi_esquema."Clientes"
WHERE rut LIKE '15%';
"nombre","apellido","edad","rut","ciudad"
"Carlos","Muñoz",41,"15.234.567-8","Concepción"
"Sara","Díaz",35,"15.555.234-3","Temuco"

Todos los clientes con nombre finalizado en a
SELECT * FROM mi_esquema."Clientes"
WHERE nombre ILIKE '%a';
"nombre","apellido","edad","rut","ciudad"
"María","González",34,"9.876.543-2","Valparaíso"
"Ana","Rojas",22,"18.765.432-1","La Serena"
"Sara","Díaz",35,"15.555.234-3","Temuco"

Todos los clientes nombre empezado en P y edad mayor o igual a 30
SELECT * FROM mi_esquema."Clientes"
WHERE nombre ILIKE 'P%' AND edad >= 30;
"nombre","apellido","edad","rut","ciudad"
"Pedro","Contreras",30,"14.567.890-3","Antofagasta"

Todos los clientes con rut empezado en 1, nombre no empezado en
M y edad menor a 40
SELECT * FROM mi_esquema."Clientes"
WHERE rut LIKE '1%'
  AND nombre NOT ILIKE 'M%'
  AND edad < 40;
  "nombre","apellido","edad","rut","ciudad"
"Juan","Pérez",28,"12.345.678-9","Santiago"
"Ana","Rojas",22,"18.765.432-1","La Serena"
"Pedro","Contreras",30,"14.567.890-3","Antofagasta"
"Sara","Díaz",35,"15.555.234-3","Temuco"

Todos los clientes con rut empezado en 13 o terminado en 1, con
nombres Carlos, Ana, Sara y edad entre 20 y 80
SELECT * FROM mi_esquema."Clientes"
WHERE (rut LIKE '15%' OR rut LIKE '%1')
  AND nombre IN ('Carlos','Ana','Sara')
  AND edad BETWEEN 20 AND 80;
  "nombre","apellido","edad","rut","ciudad"
"Carlos","Muñoz",41,"15.234.567-8","Concepción"
"Ana","Rojas",22,"18.765.432-1","La Serena"
"Sara","Díaz",35,"15.555.234-3","Temuco"
