CREATE TABLE jogo(
id_jogo INT AUTO_INCREMENT PRIMARY KEY,
titulo VARCHAR(100) NOT NULL,
genero VARCHAR(50),
ano_lancamento INT,
fabricante VARCHAR(50)
);

CREATE TABLE maquinas(
id_maquinas INT AUTO_INCREMENT PRIMARY KEY,
numero_serie VARCHAR(50),
id_jogo INT,
status ENUM('Ativa', 'Manuntenção' , 'Desativada') DEFAULT 'Ativa',
FOREIGN KEY (id_jogo) REFERENCES jogos(id_jogo)
);