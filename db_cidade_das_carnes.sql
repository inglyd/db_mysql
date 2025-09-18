CREATE DATABASE db_cidade_das_carnes;

USE db_cidade_das_carnes;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
	descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    valor DECIMAL(6,2) NOT NULL,
	quantidade INT NOT NULL,
    fabricante VARCHAR(100),
    id_categoria BIGINT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Bovinos', 'Carnes de gado bovino, como alcatra, picanha e costela'),
('Suínos', 'Carnes de porco, como pernil e lombo'),
('Aves', 'Carnes de frango e outras aves'),
('Embutidos', 'Produtos como linguiça e salsicha'),
('Outros', 'Produtos diversos como vísceras e preparos especiais');


INSERT INTO tb_produtos (nome, valor, quantidade, fabricante, id_categoria) VALUES
('Picanha Bovina', 179.90, 20, 'Friboi', 1),          
('Alcatra Bovina', 54.90, 25, 'Minerva', 1),         
('Costela Suína', 32.90, 30, 'Aurora', 2),           
('Pernil Suíno', 128.90, 40, 'Seara', 2),             
('Coxa de Frango', 15.90, 50, 'Sadia', 3),           
('Linguiça Toscana', 24.90, 35, 'Aurora', 4),        
('Frango Inteiro', 14.90, 45, 'Perdigão', 3),        
('Fígado Bovino', 19.90, 20, 'Friboi', 5);               


SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 50.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
 
SELECT * FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.id_categoria = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.id_categoria = tb_categorias.id WHERE tb_categorias.nome = 'Aves';