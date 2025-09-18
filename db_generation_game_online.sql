CREATE DATABASE db_generation_game_online;

USE db_generation_game_online;

CREATE TABLE tb_classes(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    habilidade_principal VARCHAR(255) NOT NULL,
    nivel_base INT 
);

CREATE TABLE tb_personagens(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    nivel INT,
    pontos_vida INT,
    ataque INT,
    id_classe BIGINT,
    FOREIGN KEY (id_classe) REFERENCES tb_classes(id)
);

INSERT INTO tb_classes(nome, habilidade_principal, nivel_base) VALUES
('Guerreiro', 'Força', 1),
('Mago', 'Magia', 1),
('Arqueiro', 'Destreza', 1),
('Paladino', 'Defesa', 1),
('Assassino', 'Agilidade', 1);

INSERT INTO tb_personagens(nome, nivel, pontos_vida, ataque, id_classe) VALUES
('Thorinca', 5, 500, 1770, 1),   
('Elena', 7, 300, 7790, 2),   
('Legolas', 6, 350, 8660, 3), 
('Arthur', 4, 600, 600, 4),  
('Chade', 8, 280, 1000, 5),  
('Morgana', 9, 320, 1010, 2),
('Ragnarca', 10, 700, 950, 1), 
('Sylvanas', 6, 340, 6685, 3);

SELECT * FROM tb_personagens WHERE ataque > 2000;

SELECT * FROM tb_personagens WHERE ataque BETWEEN 1000 AND 2000;

SELECT * FROM tb_personagens WHERE nome LIKE "%C%";
 
SELECT * FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.id_classe = tb_classes.id;

SELECT * FROM tb_personagens INNER JOIN tb_classes 
ON tb_personagens.id_classe = tb_classes.id WHERE tb_classes.nome = 'Arqueiro';