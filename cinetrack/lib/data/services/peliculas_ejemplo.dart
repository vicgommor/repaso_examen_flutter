class PeliculasEjemplo {
  List<String> getGeneros() => ['Ciencia ficción', 'Drama', 'Animación', 'Terror'];
  List<Map<String, dynamic>> getPeliculas() => [
    {'id':1,'titulo':'Interstellar','genero':'Ciencia ficción','anio':2014,'duracion':169,'descripcion':'Un viaje espacial en busca de un nuevo hogar.'},
    {'id':2,'titulo':'Whiplash','genero':'Drama','anio':2014,'duracion':107,'descripcion':'Un joven batería persigue la excelencia musical.'},
    {'id':3,'titulo':'El viaje de Chihiro','genero':'Animación','anio':2001,'duracion':125,'descripcion':'Una niña descubre un mundo de espíritus.'},
    {'id':4,'titulo':'Get Out','genero':'Terror','anio':2017,'duracion':104,'descripcion':'Una visita familiar se convierte en una pesadilla.'},
    {'id':5,'titulo':'Arrival','genero':'Ciencia ficción','anio':2016,'duracion':116,'descripcion':'Una lingüista intenta comunicarse con visitantes extraterrestres.'},
    {'id':6,'titulo':'La La Land','genero':'Drama','anio':2016,'duracion':128,'descripcion':'Dos artistas persiguen sus sueños en Los Ángeles.'},
  ];
}
