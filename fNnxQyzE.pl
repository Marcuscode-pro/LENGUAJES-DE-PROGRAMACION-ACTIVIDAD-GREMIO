%--- Personajes(nombre, nivel, vida) --
personaje('Elara', 5, 100).
personaje('Kael', 3, 80).
personaje('Rin', 7, 120).
personaje('Marcos', 8, 200).
%--- MISIONES(id, nombre, dificultad ---
mision(m1, 'Bosque de Sombras', 2, 50).
mision(m2, 'Cueva del dragon', 5, 120).
mision(m3, 'Torre Arcana', 7, 200).
%--- INVENTARIOS(PERSONAJES, LISTA DE OBJETOS) ---
inventario('Elara', [espada, escudo, porcion]).
inventario('Kael', [arco, flechas]).
inventario('Rin', [varita, grimorio, pocion, amuleto]).
inventario('Marcos', [espada, escudo, porcion, grimorio,'Guantalete de Thanos']).
%--- OBJETOS REQUERIDOS POR MISION ---
requiere(m2, escudo). requiere(m2, pocion).
requiere(m3, grimorio). requiere(m3, pocion).
%--- ARMAS(nombre, daño, elemento ---
arma('Guantalete de Thanos', 90, fuego).
arma('Scar', 20, fuego).
arma('La llama', 50, veneno).

tiene('Marcos', arma('Guantalete de Thanos', 90, fuego)).


