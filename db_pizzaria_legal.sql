CREATE DATABASE db_pizzaria_legal;

USE db_pizzaria_legal;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
	descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_pizzas(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
	tamanho VARCHAR(100) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
    borda_recheada BOOLEAN NOT NULL,
    id_categoria BIGINT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tradicional', 'Sabores clássicos e populares'),
('Especial', 'Combinações diferenciadas e exclusivas'),
('Doce', 'Pizzas doces e sobremesas'),
('Vegetariana', 'Opções sem carne, com vegetais frescos'),
('Premium', 'Ingredientes nobres e importados');

INSERT INTO tb_pizzas (nome, tamanho, valor, borda_recheada, id_categoria) VALUES
('Mussarela', 'Grande', 39.90, FALSE, 1),
('Calabresa', 'Média', 34.90, TRUE, 1),
('Frango com Catupiry', 'Grande', 44.90, TRUE, 2),
('Quatro Queijos', 'Média', 42.90, FALSE, 2),
('Chocolate com Morango', 'Grande', 49.90, TRUE, 3),
('Brigadeiro', 'Média', 37.90, FALSE, 3),
('Vegetariana Light', 'Grande', 45.90, TRUE, 4),
('Camarão Gourmet', 'Grande', 69.90, TRUE, 5);

SELECT * FROM tb_pizzas WHERE valor > 45.00;

SELECT * FROM tb_pizzas WHERE valor BETWEEN 50.00 AND 100.00;

SELECT * FROM tb_pizzas WHERE nome LIKE "%M%";
 
SELECT * FROM tb_pizzas INNER JOIN tb_categorias 
ON tb_pizzas.id_categoria = tb_categorias.id;

SELECT * FROM tb_pizzas INNER JOIN tb_categorias
ON tb_pizzas.id_categoria = tb_categorias.id WHERE tb_categorias.nome = 'Doce';