---Utilizando GROUP BY e HAVING---


--Nös temos 2 funcionärios na locadora, cujos IDs säo I e 2.
--Queremos dar um binus para o funcionärio com o maior de vendas (Maior em termos de quantidade de
--pagamentos, e näo de quantidade de dinheiro).
select * from payment
select staff_id,  count(amount) from payment
group by staff_id;




---Um estudo  sendo conduzido para ver a relacäo entre o cursto de reposicäo de um filme e a sua classificacäo (R, PG- 13, etc)
--Qual é a média de custo de reposicäo por classificacäo?


--Utilizei o Round para quebrar a quantidade de casa decimais
select * from film;

select distinct(rating), round(avg(replacement_cost), 2) from film
group by rating;


--Estamos fazendo uma promocäo para premiar nossos top 5 clientes com cupons de desconto.

select customer_id, sum(amount) from payment
group by customer_id
order by sum(amount) desc -- aqui eu chamei minha função de agregação dentro do Order By
limit 5;



--Serviços premium para os clientes mais fiéis ao nosso estabelecimento, vamos dar um status premium para os clientes que efeturam 40 ou mais transações de pagamento conosco.

select customer_id, count(payment_date) from payment
group by customer_id
having count(payment_date) >= 40; --Contando os clientes acima de 40 transações



--IDs dos clientes que já gastaram mais de $100 em pagamentos com o funcionário cujo o staff é igual a 2

select customer_id, sum(amount) from payment
where staff_id = 2
group by customer_id
having sum(amount) > 100;




