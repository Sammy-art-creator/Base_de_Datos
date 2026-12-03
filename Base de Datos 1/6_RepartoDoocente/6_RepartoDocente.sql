CREATE TABLE profesores (
  dni CHAR(9) PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL
);
CREATE TABLE asignatura(
  cod_asig CHAR(10) PRIMARY KEY,
  nombre VARCHAR (100) NOT NULL,
  hrsSemanales INT NOT NULL
);
CREATE TABLE grupo(
  cod_gru CHAR(10) PRIMARY KEY,
  curso VARCHAR(50) NOT NULL,
  turno VARCHAR(50) NOT NULL
);
CREATE TABLE imparte(
  aula VARCHAR(50) NOT NULL,
  dni_profesor CHAR(9),
  cod_asignatura CHAR(10),
  cod_grupo CHAR(10),
  CONSTRAINT pk_imparte PRIMARY KEY (cod_asignatura, cod_grupo),
  CONSTRAINT fk_dni FOREIGN KEY(dni_profesor) REFERENCES profesores(dni),
  CONSTRAINT fk_asignatura FOREIGN KEY(cod_asignatura) REFERENCES asignatura(cod_asig),
  CONSTRAINT fk_grupo FOREIGN KEY(cod_grupo) REFERENCES grupo(cod_gru)
);