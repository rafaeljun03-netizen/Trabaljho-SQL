DROP TABLE IF EXISTS pedido;
DROP TABLE IF EXISTS produtos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
    id INTEGER PRIMARY KEY,
    nome VARCHAR(100),
    cidade VARCHAR(100)
);

INSERT INTO clientes (id, nome, cidade) VALUES
(1, 'Ana', 'São Paulo'),
(2, 'Bruno', 'Rio de Janeiro'),
(3, 'Carla', 'São Paulo'),
(4, 'Diego', 'Belo Horizonte'),
(5, 'Thomas', 'São Paulo');

CREATE TABLE produtos (
    id INTEGER PRIMARY KEY,
    nome VARCHAR(100),
    preco DECIMAL(10,2),
    estoque INTEGER,
    categoria VARCHAR(50)
);

INSERT INTO produtos (id, nome, preco, estoque, categoria) VALUES
(1, 'Elden Ring', 249.90, 100, 'RPG'),
(2, 'Minecraft', 99.99, 50, 'Sandbox'),
(3, 'Hollow Knight', 46.99, 30, 'Aventura'),
(4, 'GTA V', 79.90, 20, 'Aventura'),
(5, 'Cyberpunk 2077', 199.90, 100, 'RPG');

CREATE TABLE pedido (
    id INTEGER PRIMARY KEY,
    cliente_id INTEGER,
    produto_id INTEGER,
    quantidade INTEGER,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

INSERT INTO pedido (id, cliente_id, produto_id, quantidade) VALUES
(1, 1, 1, 2),
(2, 1, 3, 1),
(3, 2, 5, 1),
(4, 3, 1, 3),
(5, 3, 2, 2),
(6, 5, 4, 1),
(7, 5, 3, 4);

SELECT * FROM clientes;
SELECT * FROM produtos;
SELECT * FROM pedido;

SELECT 
    c.nome AS cliente,
    p.nome AS produto,
    pedido.quantidade
FROM pedido 
JOIN clientes  ON pedido.cliente_id = clientes.id
JOIN produtos  ON pedido.produto_id = produtos.id;