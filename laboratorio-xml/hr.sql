SELECT XMLELEMENT("HR_Database",
         -- 1. Colección de REGIONS
         XMLELEMENT("REGIONS",
           (SELECT XMLAGG(
                     XMLELEMENT("REGION",
                       XMLFOREST(
                         region_id AS "region_id",
                         region_name AS "region_name"
                       )
                     )
                   ) FROM regions)
         ),
         -- 2. Colección de COUNTRIES
         XMLELEMENT("COUNTRIES",
           (SELECT XMLAGG(
                     XMLELEMENT("COUNTRY",
                       XMLFOREST(
                         country_id AS "country_id",
                         country_name AS "country_name",
                         region_id AS "region_id"
                       )
                     )
                   ) FROM countries)
         ),
         -- 3. Colección de LOCATIONS
         XMLELEMENT("LOCATIONS",
           (SELECT XMLAGG(
                     XMLELEMENT("LOCATION",
                       XMLFOREST(
                         location_id AS "location_id",
                         street_address AS "street_address",
                         postal_code AS "postal_code",
                         city AS "city",
                         state_province AS "state_province",
                         country_id AS "country_id"
                       )
                     )
                   ) FROM locations)
         ),
         -- 4. Colección de DEPARTMENTS
         XMLELEMENT("DEPARTMENTS",
           (SELECT XMLAGG(
                     XMLELEMENT("DEPARTMENT",
                       XMLFOREST(
                         department_id AS "department_id",
                         department_name AS "department_name",
                         manager_id AS "manager_id",
                         location_id AS "location_id"
                       )
                     )
                   ) FROM departments)
         ),
         -- 5. Colección de JOBS
         XMLELEMENT("JOBS",
           (SELECT XMLAGG(
                     XMLELEMENT("JOB",
                       XMLFOREST(
                         job_id AS "job_id",
                         job_title AS "job_title",
                         min_salary AS "min_salary",
                         max_salary AS "max_salary"
                       )
                     )
                   ) FROM jobs)
         ),
         -- 6. Colección de EMPLOYEES
         XMLELEMENT("EMPLOYEES",
           (SELECT XMLAGG(
                     XMLELEMENT("EMPLOYEE",
                       XMLFOREST(
                         employee_id AS "employee_id",
                         first_name AS "first_name",
                         last_name AS "last_name",
                         email AS "email",
                         phone_number AS "phone_number",
                         TO_CHAR(hire_date, 'YYYY-MM-DD') AS "hire_date", -- Formato requerido por el XSD
                         job_id AS "job_id",
                         salary AS "salary",
                         commission_pct AS "commission_pct",
                         manager_id AS "manager_id",
                         department_id AS "department_id"
                       )
                     )
                   ) FROM employees)
         ),
         -- 7. Colección de JOB_HISTORY
         XMLELEMENT("JOB_HISTORY",
           (SELECT XMLAGG(
                     XMLELEMENT("JOB_HISTORY",
                       XMLFOREST(
                         employee_id AS "employee_id",
                         TO_CHAR(start_date, 'YYYY-MM-DD') AS "start_date",
                         TO_CHAR(end_date, 'YYYY-MM-DD') AS "end_date",
                         job_id AS "job_id",
                         department_id AS "department_id"
                       )
                     )
                   ) FROM job_history)
         )
       ).getClobVal() AS xml_resultado
FROM DUAL;