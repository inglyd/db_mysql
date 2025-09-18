CREATE DATABASE db_farmacia_bem_estar;

USE db_farmacia_bem_estar;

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
('Medicamentos', 'Produtos usados para tratamento de doenças'),
('Higiene', 'Produtos de higiene pessoal'),
('Cosméticos', 'Produtos de beleza e cuidados estéticos'),
('Suplementos', 'Vitaminas e minerais para reforço da saúde'),
('Infantil', 'Produtos voltados para o cuidado de bebês e crianças');


INSERT INTO tb_produtos (nome, valor, quantidade, fabricante, id_categoria) VALUES
('Dipirona Sódica 500mg', 12.90, 100, 'Medley', 1),        
('Paracetamol 750mg', 15.50, 80, 'EMS', 1),                
('Sabonete Antibacteriano', 6.90, 200, 'Protex', 2),      
('Shampoo Anticaspa', 22.90, 60, 'Clear', 2),              
('Batom Matte Vermelho', 29.90, 50, 'Avon', 3),            
('Vitamina C 500mg', 39.90, 40, 'Sundown', 4),            
('Leite Infantil em Pó', 59.90, 30, 'Nestlé', 5),         
('Lenço Umedecido Baby', 14.90, 90, 'Pampers', 5);         


SELECT * FROM tb_produtos WHERE valor > 50.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 5.00 AND 60.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
 
SELECT * FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.id_categoria = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.id_categoria = tb_categorias.id WHERE tb_categorias.nome = 'Cosméticos';