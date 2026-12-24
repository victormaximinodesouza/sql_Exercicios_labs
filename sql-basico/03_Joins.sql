-- Exercicios utilizando JOINS -- 




-- INNER JOIN, AS, FULL OUTER JOIN, LEFT OUTER JOIN, RIGHT OUTER JOIN, UNIONN ALL

--Enviar um e-mail de promoção para clientes apenas da California
select district, email from address
inner join customer
on customer.address_id = address.address_id
where district ilike 'Ca%';


---Extrair uma lista de todos os filmes que o ator 'Nick Wahlberg' faz parte
select first_name, last_name, title from film_actor
inner join actor
on film_actor.actor_id = actor.actor_id
inner join film
on film.film_id = film_actor.film_id
where actor.first_name like 'N%' 
and actor.last_name like 'W%'