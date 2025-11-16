-- 1. Afficher l’id, first_name, last_name des employés qui n’ont pas d’équipe:

select id, first_name, last_name from employee where team_id is null;

--2. Afficher l’id, first_name, last_name des employés qui n’ont jamais pris de congé de leur vie:

select e.id, e.first_name, e.last_name from Employee e left join LeaveTable l ON l.employee_id = e.id where l.id is null;

--3. Afficher les congés de tel sorte qu’on voie l’id du congé, le début du congé, la fin du congé, le nom & prénom de l’employé qui prend congé et le nom de son équipe:

select l.id, l.start_date, l.end_date, e.first_name, e.last_name, t.name from leave join employee on e.id==l.employee_id left join team on t.id = e.team_id;

-- 4. Affichez par le nombre d’employés par contract_type, vous devez afficher le type de contrat, et le nombre d’employés associés;

select contract_type, count(*) from employee group by contract_type;

-- 5. Afficher le nombre d’employés en congé aujourd'hui. La période de congé s'étend de start_date inclus jusqu’à end_date inclus:

select count(*) from LeaveTable where CURRENT_DATE between start_date and end_date;