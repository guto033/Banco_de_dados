- A1. Liste o nome de cada produto ao lado do nome da sua categoria, ordenado por categoria e, dentro dela, por produto.

- A2. Liste o pedido_id, a data e o nome do cliente de cada pedido com status 'entregue', ordenado por pedido_id.

- B1. Para cada item vendido, mostre pedido_id, o nome do cliente, o nome do produto e o nome da categoria.

- B2. Liste os produtos distintos (nome e categoria) já comprados pela cliente 'Ana Souza'.
  
select pr.nome, ct.nome
from produto pr
left join categoria ct on pr.categoria_id = ct.categoria_id
order by pr.categoria_id


select pd.pedido_id, pd.data_pedido, cl.nome, pd.status
from pedido pd
right join cliente cl on cl.cliente_id = pd.cliente_id 
where pd.status = 'entregue'
order by pd.pedido_id


select pd.pedido_id, cl.nome, pr.nome, ca.nome
from pedido pd
inner join cliente cl on cl.cliente_id = pd.cliente_id
inner join item_pedido ip 
    ON ip.pedido_id = pd.pedido_id
INNER JOIN produto pr 
    ON pr.produto_id = ip.produto_id
inner join categoria ca 
    ON ca.categoria_id = pr.categoria_id
    
SELECT DISTINCT pr.nome, pr.nome, cl.nome
FROM cliente cl
INNER JOIN pedido pd
    ON cl.cliente_id = pd.cliente_id
INNER JOIN item_pedido ip
    ON pd.pedido_id = ip.pedido_id
INNER JOIN produto pr
    ON ip.produto_id = pr.produto_id
WHERE cl.nome = 'Ana Souza'
    
 

