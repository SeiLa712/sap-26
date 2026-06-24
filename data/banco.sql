
-- Cria o banco de dados sistema_trocas
CREATE DATABASE IF NOT EXISTS saep_db;

-- UTILIZA O BANCO CRIADO PARA CRIAÇÃO DAS TABELAS
USE saep_db;

-- Deleta as tabelas antigas caso existam
DROP TABLE IF EXISTS usuarios;
DROP TABLE IF EXISTS produtos;

-- Tabela usuários
CREATE TABLE usuarios(
	id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100),
    email VARCHAR(100) unique,
    senha VARCHAR(255),
    telefone VARCHAR(20),
    foto VARCHAR(255),
    perfil ENUM('administrador', 'ofertante', 'interessado')
);

-- Tabela produtos
CREATE TABLE produtos(
	id INT AUTO_INCREMENT PRIMARY KEY,
	nome VARCHAR(100),
	descricao TEXT,
    estoque INT DEFAULT 0,
    estoque_minimo INT DEFAULT 0,
    foto VARCHAR(255),
	is_publico BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id) ON DELETE CASCADE,
    id_usuario INT
);

-- senha: greg
-- INSERTS DE USUÁRIOS
-- ADM
INSERT INTO usuarios(nome, email, senha, telefone, perfil)
VALUES(
	'Admin Greg', 
    'greg@gmail.com', 
    '$2a$10$bnVggkOhZQJP9ipjXWe01eztcGAB/T3ptXbA36MzwiAyAn6EkYaca', 
    '2740028922', 
    'administrador'
);

INSERT INTO usuarios(nome, email, senha, telefone, perfil)
VALUES(
	'João Ofertante', 
    'ofertante@gmail.com', 
    '$2a$10$bnVggkOhZQJP9ipjXWe01eztcGAB/T3ptXbA36MzwiAyAn6EkYaca', 
    '2740028922',
    'ofertante'
);

INSERT INTO usuarios(nome, email, senha, telefone, perfil)
VALUES(
	'Bruce Interessado', 
    'interessado@gmail.com', 
    '$2a$10$bnVggkOhZQJP9ipjXWe01eztcGAB/T3ptXbA36MzwiAyAn6EkYaca', 
    '2740028922',
    'interessado'
);



INSERT INTO produtos(nome, descricao, estoque, estoque_minimo, foto, id_usuario)
VALUES(
	'martelos', 
    'martelãozao',
    10, 
    5, 
    'foto1.jpg', 
    1
);

INSERT INTO produtos(nome, descricao, estoque, estoque_minimo, foto, id_usuario)
VALUES(
	'martelos', 
    'martelãozao',
    10, 
    5, 
    'foto1.jpg',
    1
);

INSERT INTO produtos(nome, descricao, estoque, estoque_minimo, foto,id_usuario)
VALUES(
	'pregos', 
    'pregozinhos',
    10, 
    5, 
    'foto1.jpg', 
    1
);










	
