---Utilizando GROUP BY e HAVING---

--Nessa Query, realizei um retorno dos clientes que gastaram pelo menos 110 com funcionário cujo ID é 2

select customer_id,sum(amount) from  payment
where staff_id = 2
group by customer_id
having sum(amount) > 110;



-- Quantos filmes começam com a letra J?

select count(*) from film
where title like 'J%';

--Qual cliente tem o maior customer_id e seu nome começa com 'E' e tem um id de endereço (address_id) menor que 500?

select * from customer;

select first_name, last_name from customer 
where first_name like 'E%'
and address_id < 500
order by customer_id desc
limit 1






