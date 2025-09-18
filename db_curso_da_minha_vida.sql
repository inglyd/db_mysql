CREATE DATABASE db_curso_da_minha_vida;

USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
	descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_cursos(
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    carga_horaria INT NOT NULL,
    valor DECIMAL(8,2) NOT NULL,
    instrutor VARCHAR(100),
    id_categoria BIGINT,
    FOREIGN KEY (id_categoria) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
('Tecnologia', 'Cursos voltados para programação e TI'),
('Negócios', 'Cursos de gestão, administração e marketing'),
('Design', 'Cursos de design gráfico e UX/UI'),
('Idiomas', 'Cursos de inglês, espanhol e outras línguas'),
('Saúde', 'Cursos de bem-estar, nutrição e enfermagem');


INSERT INTO tb_cursos (titulo, carga_horaria, valor, instrutor, id_categoria) VALUES
('Introdução à Programação em Python', 40, 199.90, 'Carlos Silva', 1),
('Desenvolvimento Web com JavaScript', 60, 299.90, 'Maria Oliveira', 1),
('Gestão de Projetos Ágeis', 30, 249.90, 'João Santos', 2),
('Marketing Digital para Iniciantes', 25, 1199.90, 'Fernanda Souza', 2),
('Design Gráfico com Photoshop', 35, 2290.90, 'Ricardo Lima', 3),
('Inglês Básico para Conversação', 50, 1199.90, 'Ana Costa', 4),
('Espanhol Intermediário', 45, 219.90, 'Paulo Mendes', 4),
('Nutrição e Hábitos Saudáveis', 20, 149.90, 'Luciana Rocha', 5);        


SELECT * FROM tb_cursos WHERE valor > 500.00;

SELECT * FROM tb_cursos WHERE valor BETWEEN 600.00 AND 1000.00;

SELECT * FROM tb_cursos WHERE titulo LIKE "%J%";
 
SELECT * FROM tb_cursos INNER JOIN tb_categorias 
ON tb_cursos.id_categoria = tb_categorias.id;

SELECT * FROM tb_cursos INNER JOIN tb_categorias
ON tb_cursos.id_categoria = tb_categorias.id WHERE tb_categorias.nome = 'JavaScript';