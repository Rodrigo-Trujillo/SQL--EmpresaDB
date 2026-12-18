-- ============================================================
-- TALLER PRÁCTICO: CONSULTAS SQL - MySQL I
-- Base de datos: EmpresaDB (tablas Departamento y Empleado)
-- Estudiante: Rodrigo Andrés Trujillo Cortés
-- ============================================================

USE EmpresaDB;

-- ============================================================
-- NIVEL 3. FUNCIONES DE AGREGACIÓN
-- ============================================================

-- 1. Salario promedio de todos los empleados
SELECT AVG(Salario) AS salario_promedio
FROM Empleado;

-- 2. Salario más alto y más bajo de la empresa
SELECT MAX(Salario) AS salario_maximo,
       MIN(Salario) AS salario_minimo
FROM Empleado;

-- 3. Número total de empleados registrados
SELECT COUNT(*) AS total_empleados
FROM Empleado;

-- 4. Suma de todos los salarios de la empresa
SELECT SUM(Salario) AS suma_salarios
FROM Empleado;

-- 5. Edad promedio de los empleados
SELECT AVG(Edad) AS edad_promedio
FROM Empleado;

-- ============================================================
-- NIVEL 4. AGRUPAMIENTO - GROUP BY Y HAVING
-- ============================================================

-- 6. Cantidad de empleados por departamento
SELECT DeptID, COUNT(*) AS cantidad_empleados
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- 7. Salario promedio de cada departamento
SELECT DeptID, AVG(Salario) AS salario_promedio
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- 8. Departamentos con más de 3 empleados
SELECT DeptID, COUNT(*) AS cantidad_empleados
FROM Empleado
GROUP BY DeptID
HAVING COUNT(*) > 3;

-- 9. Departamentos con salario promedio superior a $4.000.000
SELECT DeptID, AVG(Salario) AS salario_promedio
FROM Empleado
GROUP BY DeptID
HAVING AVG(Salario) > 4000000;

-- 10. Salario máximo registrado en cada departamento
SELECT DeptID, MAX(Salario) AS salario_maximo
FROM Empleado
GROUP BY DeptID
ORDER BY DeptID;

-- ============================================================
-- NIVEL 5. CONSULTAS CON RELACIONES - JOIN
-- ============================================================

-- 11. Nombre y apellido de cada empleado con el nombre de su departamento
SELECT e.Nombre, e.Apellido, d.NombreDepto
FROM Empleado AS e
INNER JOIN Departamento AS d ON e.DeptID = d.DeptID;

-- 12. Empleados que pertenecen al departamento de Tecnología
SELECT e.EmpID, e.Nombre, e.Apellido, e.Edad, e.Salario, d.NombreDepto
FROM Empleado AS e
INNER JOIN Departamento AS d ON e.DeptID = d.DeptID
WHERE d.NombreDepto = 'Tecnologia';

-- 13. Nombre de cada departamento y cantidad de empleados asociados
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
LEFT JOIN Empleado AS e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
ORDER BY d.DeptID;

-- 14. Empleados que trabajan en departamentos ubicados en el edificio principal
SELECT e.EmpID, e.Nombre, e.Apellido, d.NombreDepto, d.Ubicacion
FROM Empleado AS e
INNER JOIN Departamento AS d ON e.DeptID = d.DeptID
WHERE d.Ubicacion LIKE '%Edificio principal%';

-- 15. Departamento, nombre completo y salario, ordenado por departamento
--     y salario de mayor a menor
SELECT d.NombreDepto,
       CONCAT(e.Nombre, ' ', e.Apellido) AS nombre_completo,
       e.Salario
FROM Empleado AS e
INNER JOIN Departamento AS d ON e.DeptID = d.DeptID
ORDER BY d.NombreDepto ASC, e.Salario DESC;

-- ============================================================
-- NIVEL 6. SUBCONSULTAS
-- ============================================================

-- 16. Empleados con salario superior al promedio de la empresa
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario > (SELECT AVG(Salario) FROM Empleado);

-- 17. Empleados que reciben el salario más alto de toda la empresa
SELECT EmpID, Nombre, Apellido, Salario
FROM Empleado
WHERE Salario = (SELECT MAX(Salario) FROM Empleado);

-- 18. Empleados con salario superior al promedio de su departamento
SELECT e.EmpID, e.Nombre, e.Apellido, e.Salario, e.DeptID
FROM Empleado AS e
WHERE e.Salario > (
    SELECT AVG(e2.Salario)
    FROM Empleado AS e2
    WHERE e2.DeptID = e.DeptID
);

-- 19. Departamento con el mayor número de empleados
--     (usa HAVING con el máximo para no perder empates)
SELECT d.NombreDepto, COUNT(e.EmpID) AS cantidad_empleados
FROM Departamento AS d
INNER JOIN Empleado AS e ON d.DeptID = e.DeptID
GROUP BY d.DeptID, d.NombreDepto
HAVING COUNT(e.EmpID) = (
    SELECT MAX(cantidad)
    FROM (
        SELECT COUNT(*) AS cantidad
        FROM Empleado
        GROUP BY DeptID
    ) AS conteo
);