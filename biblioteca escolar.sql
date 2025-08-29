CREATE DATABASE biblioteca_escolar;
USE biblioteca_escolar;

CREATE TABLE pessoa (
    CPF CHAR(11) PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    data_nasc DATE
);

CREATE TABLE autor (
    autor_ID INT AUTO_INCREMENT PRIMARY KEY,
    CPF CHAR(11) UNIQUE,
    FOREIGN KEY (CPF) REFERENCES pessoa(CPF)
);

CREATE TABLE aluno (
    matricula INT AUTO_INCREMENT PRIMARY KEY,
    CPF CHAR(11) UNIQUE,
    entrada DATE,
    ativo BOOLEAN,
    FOREIGN KEY (CPF) REFERENCES pessoa(CPF)
);

CREATE TABLE curso (
    codigo INT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL
);

-- Relacionamento Aluno x Curso
CREATE TABLE cursa (
    matricula INT,
    curso_codigo INT,
    PRIMARY KEY (matricula, curso_codigo),
    FOREIGN KEY (matricula) REFERENCES aluno(matricula),
    FOREIGN KEY (curso_codigo) REFERENCES curso(codigo)
);



CREATE TABLE turma (
    codigo INT PRIMARY KEY,
    semestre VARCHAR(10)
);

CREATE TABLE livro (
    ISBN CHAR(13) PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    ano INT,
    editora VARCHAR(255)
);

-- Relacionamento N:N Livro x Autor
CREATE TABLE livro_autor (
    ISBN CHAR(13),
    autor_ID INT,
    PRIMARY KEY (ISBN, autor_ID),
    FOREIGN KEY (ISBN) REFERENCES livro(ISBN),
    FOREIGN KEY (autor_ID) REFERENCES autor(autor_ID)
);

CREATE TABLE emprestimo (
    emprestimo_ID INT AUTO_INCREMENT PRIMARY KEY,
    matricula INT,
    ISBN CHAR(13),
    data_emprestimo DATE,
    data_devolucao DATE,
    FOREIGN KEY (matricula) REFERENCES aluno(matricula),
    FOREIGN KEY (ISBN) REFERENCES livro(ISBN)
);

-- Pessoas
INSERT INTO pessoa (CPF, nome, data_nasc)
VALUES
('12345678911', 'Jeff Kinney', '2007-04-01'),
('12345678912', 'Dave Pilkey', '1997-09-01'),
('12345678913', 'Dante Alighieri', '1321-12-25');

-- Autores 
INSERT INTO autor (CPF)
VALUES
('12345678911'), -- Jeff
('12345678912'), -- Pilkey
('12345678913'); -- Dante

-- Aluno 
INSERT INTO aluno (CPF, entrada, ativo)
VALUES
('12345678913', '2024-02-10', TRUE);

-- curso e turma

INSERT INTO curso (codigo, nome)
VALUES
(101, 'Biologia'),
(102, 'Engenharia de Software');

INSERT INTO turma (codigo, semestre)
VALUES
(1, '2025-1'),
(2, '2025-2');

-- relacionando aluno e curso 
INSERT INTO cursa (matricula, curso_codigo)
VALUES
(1, 101); 

-- inserindo livros
INSERT INTO livro (ISBN, titulo, ano, editora)
VALUES
('1234567891011', 'Diario de um Banana', 2007, 'Editora A'),
('1234567891012', 'Capitao Cueca', 2017, 'Editora B'),
('1234567891013', 'Divina Comedia', 2019, 'Editora C');

-- relacionar livro x autor
INSERT INTO livro_autor (ISBN, autor_ID) VALUES ('1234567891011', 1);

INSERT INTO livro_autor (ISBN, autor_ID) VALUES ('1234567891012', 2);

INSERT INTO livro_autor (ISBN, autor_ID) VALUES ('1234567891012', 3);

-- emprestimos

INSERT INTO emprestimo (matricula, ISBN, data_emprestimo, data_devolucao)
VALUES
(1, '1234567891011', '2025-08-01', '2025-08-15'),
(1, '1234567891013', '2025-08-05', NULL); 

SELECT * FROM pessoa;
SELECT * FROM autor;
SELECT * FROM aluno;
SELECT * FROM curso;
SELECT * FROM cursa;
SELECT * FROM livro;
SELECT * FROM livro_autor;
SELECT * FROM emprestimo;