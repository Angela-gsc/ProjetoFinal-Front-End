CREATE TABLE usuario (
    id_usuario INTEGER PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    foto_perfil VARCHAR(255),
    biografia VARCHAR(500)
);

CREATE TABLE filme (
    id_filme INTEGER PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    ano_lancamento DATE NOT NULL,
    poster VARCHAR(255),
    sinopse VARCHAR(1000)
);

CREATE TABLE genero (
    id_genero INTEGER PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE colecao (
    id_colecao INTEGER PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(100) NOT NULL,
    FK_USUARIO_id_usuario INTEGER NOT NULL,
    FOREIGN KEY (FK_USUARIO_id_usuario)
        REFERENCES usuario(id_usuario)
);

CREATE TABLE comentario (
    id_comentario INTEGER PRIMARY KEY AUTO_INCREMENT,
    texto VARCHAR(500) NOT NULL,
    data_comentario DATE NOT NULL,
    FK_USUARIO_id_usuario INTEGER NOT NULL,
    FK_FILME_id_filme INTEGER NOT NULL,
    FOREIGN KEY (FK_USUARIO_id_usuario)
        REFERENCES usuario(id_usuario),
    FOREIGN KEY (FK_FILME_id_filme)
        REFERENCES filme(id_filme)
);

CREATE TABLE avaliacao (
    id_avaliacao INTEGER PRIMARY KEY AUTO_INCREMENT,
    nota DECIMAL(2, 1) NOT NULL,
    FK_USUARIO_id_usuario INTEGER NOT NULL,
    FK_FILME_id_filme INTEGER NOT NULL,
    FOREIGN KEY (FK_USUARIO_id_usuario)
        REFERENCES usuario(id_usuario),
    FOREIGN KEY (FK_FILME_id_filme)
        REFERENCES filme(id_filme)
);

CREATE TABLE feedback (
    id_feedback INTEGER PRIMARY KEY AUTO_INCREMENT,
    nota DECIMAL(2, 1) NOT NULL,
    mensagem VARCHAR(500),
    FK_USUARIO_id_usuario INTEGER NOT NULL,
    FOREIGN KEY (FK_USUARIO_id_usuario)
        REFERENCES usuario(id_usuario)
);

CREATE TABLE filme_genero (
    id_filme_genero INTEGER PRIMARY KEY AUTO_INCREMENT,
    FK_FILME_id_filme INTEGER NOT NULL,
    FK_GENERO_id_genero INTEGER NOT NULL,
    FOREIGN KEY (FK_FILME_id_filme)
        REFERENCES filme(id_filme),
    FOREIGN KEY (FK_GENERO_id_genero)
        REFERENCES genero(id_genero),
    UNIQUE (FK_FILME_id_filme, FK_GENERO_id_genero)
);

CREATE TABLE filme_colecao (
    id_filme_colecao INTEGER PRIMARY KEY AUTO_INCREMENT,
    FK_COLECAO_id_colecao INTEGER NOT NULL,
    FK_FILME_id_filme INTEGER NOT NULL,
    FOREIGN KEY (FK_COLECAO_id_colecao)
        REFERENCES colecao(id_colecao),
    FOREIGN KEY (FK_FILME_id_filme)
        REFERENCES filme(id_filme),
    UNIQUE (FK_COLECAO_id_colecao, FK_FILME_id_filme)
);