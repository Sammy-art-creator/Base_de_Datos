CREATE TABLE socio (
  codigo VARCHAR(10) PRIMARY KEY,
  dni VARCHAR(9) UNIQUE NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  telefono INT NOT NULL
);
CREATE TABLE libro(
  isbn VARCHAR(10) PRIMARY KEY,
  titulo VARCHAR(100) NOT NULL,
  autor VARCHAR(50) NOT NULL,
  anyopublicacion DATE
);
CREATE TABLE prestamo(
  num_identificador INT PRIMARY KEY,
  f_prestamo DATE NOT NULL,
  f_devolucion DATE NOT NULL,
  cod_socio VARCHAR(10) NOT NULL,
  cod_isbn VARCHAR(10) NOT NULL,
  CONSTRAINT fk_cod_socio FOREIGN KEY (cod_socio) REFERENCES socio(codigo),
  CONSTRAINT fk_cod_isbn FOREIGN KEY (cod_isbn) REFERENCES libro(isbn)
);