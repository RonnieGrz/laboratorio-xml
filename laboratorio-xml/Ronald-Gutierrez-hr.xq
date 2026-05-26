xquery version "3.1";

(: 
   Asignatura: Bases de Datos Avanzadas
   Laboratorio 1: Consulta FLWOR con combinación de dos tablas en eXist-db
:)

declare option exist:serialize "method=xml media-type=text/xml indent=yes";

(: 1. Recuperamos el documento XML almacenado en nuestra colección de eXist-db :)
let $doc := doc("/db/apps/hr_app/Ronald-Gutierrez-hq.xml")

(: 2. Iteramos en paralelo sobre los elementos de ambas colecciones (Tablas) :)
for $emp in $doc/HR_Database/EMPLOYEES/EMPLOYEE
for $dept in $doc/HR_Database/DEPARTMENTS/DEPARTMENT

(: 3. Realizamos la condición de JOIN o combinación relacional :)
where $emp/department_id = $dept/department_id

(: 4. Ordenamos los resultados por nombre de departamento y luego por apellido :)
order by $dept/department_name, $emp/last_name

return
    <EmpleadoDepartamento>
        <EmpleadoID>{$emp/employee_id/text()}</EmpleadoID>
        <NombreCompleto>{concat($emp/first_name/text(), ' ', $emp/last_name/text())}</NombreCompleto>
        <Puesto>{$emp/job_id/text()}</Puesto>
        <DepartamentoID>{$dept/department_id/text()}</DepartamentoID>
        <NombreDepartamento>{$dept/department_name/text()}</NombreDepartamento>
    </EmpleadoDepartamento>