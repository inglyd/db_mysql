CREATE DATABASE db_construindo_vidas;

USE db_construindo_vidas;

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
('Cimento e Argamassa', 'Produtos para alvenaria e reboco'),
('Tintas e Acabamentos', 'Tintas, vernizes e materiais de acabamento'),
('Ferragens', 'Pregos, parafusos e dobradiças'),
('Elétrica', 'Fios, lâmpadas e disjuntores'),
('Hidráulica', 'Canos, conexões e torneiras');

INSERT INTO tb_produtos (nome, valor, quantidade, fabricante, id_categoria) VALUES
('Cimento CP-II 50kg', 32.90, 100, 'Votorantim', 1),
('Argamassa AC-I 20kg', 18.50, 80, 'Quartzolit', 1),
('Tinta Acrílica 18L', 249.90, 30, 'Suvinil', 2),
('Verniz Marítimo 3,6L', 89.90, 25, 'Coral', 2),
('Parafuso 5mm 100un', 15.90, 60, 'BelFix', 3),
('Lâmpada LED 9W', 12.90, 150, 'Philips', 4),
('Cano PVC 50mm 6m', 39.90, 70, 'Tigre', 5),
('Torneira de Metal', 55.00, 40, 'Deca', 5);

SELECT * FROM tb_produtos WHERE valor > 100.00;

SELECT * FROM tb_produtos WHERE valor BETWEEN 70.00 AND 150.00;

SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
 
SELECT * FROM tb_produtos INNER JOIN tb_categorias 
ON tb_produtos.id_categoria = tb_categorias.id;

SELECT * FROM tb_produtos INNER JOIN tb_categorias
ON tb_produtos.id_categoria = tb_categorias.id WHERE tb_categorias.nome = 'Hidráulica';