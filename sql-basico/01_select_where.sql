
--Quantos pagamentos feitos foram maiores que $5.00? 

select count(amount) from payment
where amount > 5;  --aqui obtivemos 3.618 pagamentos maiores de $5.00


--Quantos atores tem o primeiro nome comecando com a letra P

select count(first_name) from actor
where first_name ilike 'P%';  --Aqui utilizamos o ilike pois ele é case-insesitive, caso na minha bse estivesse um p minusculo



--De quantos distritos linicos säo nossos clientes? 

select count(distinct(district)) from address;
select * from address;



--Coletando a lista de nomes daqueles distritos distintos da questão acima:

Select distinct(district) from address; 



--Quantos filmes tem a classificacäo R e o custo de reposicäo entre $5 e $15

select count(*) from film
where rating = 'R'
and replacement_cost between 5.00 and 15.00;



--Quantos filmes tem a palavra Truman em algum lugar do titulo 
select count(*) from film
where title ilike '%Truman%';



se






