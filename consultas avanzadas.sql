/* CONSULTAS AVANZADAS 
	-SELECT
    -WHER 
    -JOIN
	-GROUP BY 
    
    - subconsultas correlacionadas 
    
    obtener empleados que ganen mas que el promedio de su departamento
    
    */
    SELECT nombre,salario,departamento_id
    FROM empleados e
    WHERE  salario > (
    SELECT AVG (salario)
    FROM empleados
    WHERE departamento_id = e.departamento_Id
    );
    /*
    -e.departamento_id conecta ambas consultas
    - la subconsulta se ejecuta por cada empleado
    - compara contra su propio grupo de registros 
    
    */
    -- error -> no es correlacionar 
    -- WHERE salario >(SELECT AVG(salario) FROM empleados)
    -- CTE(WITH) 
    -- un CTE es una tabla temporal que existe solo durante una consulta 
    
    
    -- EJEMPLO
    -- CRA UNA " TABLA VIRTUAL" -> CREAR UNA VARIABLE SQL
    WITH ventas_totales AS ( 
    select CLIENTE_id, SUM(total) AS total_ventas
    FROM ventas
    GROUP BY cliente_id
    )
    SELECT * 
    FROM ventas_totales
    WHERE total_ventas > 1000000;
    
    -- CTE VS SUBCONSULTA
    
    /* 
    CTE					SUBCONSULTA
    mas legible 		mas rapida en cosas simples 
    reutilizable		mas compacta 
    */ 
    -- JOIN AVANZADOS
    
    SELECT c,nombre, v,total
    FROM clientes c
    LEFT JOIN ventas v 
    ON c.id = v.cliente_id;
    
    -- LEFT JOIN trae TODOS los clientes, aunque no tengan ventas 
    
