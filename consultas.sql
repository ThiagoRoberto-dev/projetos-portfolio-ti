SELECT p.nome, SUM(pe.quantidade) AS total_vendido
FROM pedidos pe
JOIN produtos p ON pe.produto_id = p.id
GROUP BY p.nome;

SELECT SUM(p.preco * pe.quantidade) AS faturamento
FROM pedidos pe
JOIN produtos p ON pe.produto_id = p.id;

SELECT c.cidade, SUM(pe.quantidade) AS total
FROM pedidos pe
JOIN clientes c ON pe.cliente_id = c.id
GROUP BY c.cidade;